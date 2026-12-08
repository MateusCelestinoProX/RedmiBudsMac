import Foundation
import IOBluetooth
import Combine

@MainActor
final class BudsManager: NSObject, ObservableObject, IOBluetoothRFCOMMChannelDelegate {
    @Published var isConnected = false
    @Published var isConnecting = false
    @Published var statusText = "Desconectado"
    @Published var deviceName = "Redmi Buds 6 Play"
    @Published var macAddress = "00:13:D6:F6:39:4B"
    @Published var firmwareVersion = "—"
    @Published var vidPidText = "—"

    @Published var leftBattery: BatteryLevel?
    @Published var rightBattery: BatteryLevel?
    @Published var caseBattery: BatteryLevel?

    @Published var selectedEq: EqPreset = .balanced
    @Published var lowLatencyEnabled = false
    @Published var gestures: [GestureType: (left: GestureAction, right: GestureAction)] = [
        .doubleTap: (.playPause, .playPause),
        .tripleTap: (.nextTrack, .nextTrack),
        .longPress: (.voiceAssistant, .voiceAssistant),
        .singleTap: (.unassigned, .unassigned)
    ]

    @Published var protectHdAudio = true {
        didSet {
            if protectHdAudio {
                AudioGuard.lockBuiltInMicrophone()
            }
            refreshInputMicName()
        }
    }
    @Published var currentInputMic = "—"
    @Published var lastLog = ""

    private var device: IOBluetoothDevice?
    private var rfcommChannel: IOBluetoothRFCOMMChannel?
    private var pendingChannel: IOBluetoothRFCOMMChannel?
    private let parser = RcspStreamParser()
    private let btQueue = DispatchQueue(label: "com.mateus.RedmiBudsMac.bluetooth", qos: .userInitiated)
    private var counter: UInt8 = 0x10
    private var pollTimer: Timer?
    private var isPollingPaused = false
    private var isLowPowerPolling = false

    private let fd2dUUID = IOBluetoothSDPUUID(bytes: [
        0x00, 0x00, 0xFD, 0x2D, 0x00, 0x00, 0x10, 0x00,
        0x80, 0x00, 0x00, 0x80, 0x5F, 0x9B, 0x34, 0xFB
    ], length: 16)

    override init() {
        super.init()
        refreshInputMicName()
        connectAndSync()
        startPolling()
    }

    func refreshInputMicName() {
        currentInputMic = AudioGuard.currentDefaultInputName() ?? "Desconhecido"
    }

    func connectAndSync() {
        guard !isConnecting else { return }
        isConnecting = true
        statusText = "Conectando..."

        btQueue.async { [weak self] in
            guard let self else { return }
            let target = self.findTargetDevice()
            var aclConnected = false
            var openResult: IOReturn = kIOReturnNoDevice
            if let dev = target {
                aclConnected = dev.isConnected()
                if !aclConnected {
                    openResult = dev.openConnection()
                    aclConnected = (openResult == kIOReturnSuccess)
                }
            }

            Task { @MainActor [weak self] in
                guard let self else { return }
                self.device = target
                guard let dev = target else {
                    self.isConnecting = false
                    self.isConnected = false
                    self.statusText = "Fone não pareado no macOS"
                    return
                }
                self.macAddress = (dev.addressString ?? "00-13-D6-F6-39-4B").replacingOccurrences(of: "-", with: ":").uppercased()
                if let n = dev.name, !n.isEmpty {
                    self.deviceName = n
                }
                guard aclConnected else {
                    self.isConnecting = false
                    self.isConnected = false
                    self.statusText = "Fone fora de alcance ou na case fechada"
                    return
                }
                if self.protectHdAudio {
                    AudioGuard.lockBuiltInMicrophone()
                }
                self.refreshInputMicName()
                self.openSppChannel(on: dev)
            }
        }
    }

    func disconnectBluetooth() {
        pollTimer?.invalidate()
        pollTimer = nil
        pendingChannel = nil
        rfcommChannel?.close()
        rfcommChannel = nil
        device?.closeConnection()
        isConnecting = false
        isConnected = false
        statusText = "Desconectado"
    }

    func refreshAll() {
        guard isConnected else {
            connectAndSync()
            return
        }
        if protectHdAudio {
            AudioGuard.lockBuiltInMicrophone()
        }
        refreshInputMicName()
        sendTargetInfo()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) { [weak self] in
            self?.sendReadConfig(0x0007)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.30) { [weak self] in
            self?.sendReadConfig(0x0002)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) { [weak self] in
            self?.sendReadConfig(0x002F)
        }
    }

    func setEqPreset(_ preset: EqPreset) {
        selectedEq = preset
        send(RCSPProtocol.buildSetEqProfile(preset, counter: nextCounter()))
        lastLog = "EQ definido: \(preset.title)"
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
            self?.sendReadConfig(0x0007)
        }
    }

    func setLowLatency(_ enabled: Bool) {
        lowLatencyEnabled = enabled
        send(RCSPProtocol.buildSetLowLatency(enabled, counter: nextCounter()))
        lastLog = "Baixa latência: \(enabled ? "Ativada" : "Desativada")"
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
            self?.sendReadConfig(0x002F)
        }
    }

    func setGesture(_ type: GestureType, isLeft: Bool, action: GestureAction) {
        var current = gestures[type] ?? (.unassigned, .unassigned)
        if isLeft {
            current.left = action
        } else {
            current.right = action
        }
        gestures[type] = current
        send(RCSPProtocol.buildSetGesture(type: type, isLeft: isLeft, action: action, counter: nextCounter()))
        lastLog = "\(type.title) (\(isLeft ? "E" : "D")): \(action.title)"
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
            self?.sendReadConfig(0x0002)
        }
    }

    private nonisolated func findTargetDevice() -> IOBluetoothDevice? {
        if let paired = IOBluetoothDevice.pairedDevices() as? [IOBluetoothDevice] {
            if let byName = paired.first(where: { ($0.name ?? "").localizedCaseInsensitiveContains("Redmi Buds 6 Play") }) {
                return byName
            }
        }
        return IOBluetoothDevice(addressString: "00-13-D6-F6-39-4B")
    }

    private func openSppChannel(on dev: IOBluetoothDevice) {
        if let existing = rfcommChannel, existing.isOpen() {
            isConnecting = false
            isConnected = true
            statusText = "Conectado (RFCOMM ch \(existing.getID()))"
            startPollingIfNeeded()
            refreshAll()
            return
        }

        var channelId: BluetoothRFCOMMChannelID = 6
        if let record = dev.getServiceRecord(for: fd2dUUID) {
            var resolved: BluetoothRFCOMMChannelID = 0
            if record.getRFCOMMChannelID(&resolved) == kIOReturnSuccess, resolved > 0 {
                channelId = resolved
            }
        }

        parser.reset()
        var channel: IOBluetoothRFCOMMChannel?
        let res = dev.openRFCOMMChannelAsync(&channel, withChannelID: channelId, delegate: self)
        if res == kIOReturnSuccess {
            pendingChannel = channel
        } else {
            pendingChannel = nil
            isConnecting = false
            isConnected = false
            statusText = "Falha ao abrir canal SPP (\(res))"
        }
    }

    func setPowerMode(paused: Bool, lowPower: Bool) {
        if paused {
            guard !isPollingPaused else { return }
            isPollingPaused = true
            pollTimer?.invalidate()
            pollTimer = nil
            return
        }

        let wasPaused = isPollingPaused
        let powerChanged = (isLowPowerPolling != lowPower)
        isPollingPaused = false
        isLowPowerPolling = lowPower

        if wasPaused || powerChanged {
            startPolling()
            if wasPaused && isConnected {
                sendTargetInfo()
            }
        }
    }

    private func startPollingIfNeeded() {
        guard !isPollingPaused else { return }
        if pollTimer == nil || !(pollTimer?.isValid ?? false) {
            startPolling()
        }
    }

    private func startPolling() {
        pollTimer?.invalidate()
        guard !isPollingPaused else {
            pollTimer = nil
            return
        }
        let interval: TimeInterval = isLowPowerPolling ? 60 : 20
        let timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self, !self.isPollingPaused else { return }
                if self.protectHdAudio {
                    AudioGuard.lockBuiltInMicrophone()
                    self.refreshInputMicName()
                }
                if self.isConnected {
                    self.sendTargetInfo()
                }
            }
        }
        timer.tolerance = isLowPowerPolling ? 15 : 5
        pollTimer = timer
    }

    private func nextCounter() -> UInt8 {
        counter &+= 1
        if counter == 0 { counter = 1 }
        return counter
    }

    private func sendTargetInfo() {
        send(RCSPProtocol.buildTargetInfoRequest(counter: nextCounter()))
    }

    private func sendReadConfig(_ configId: UInt16) {
        send(RCSPProtocol.buildReadConfig(configId: configId, counter: nextCounter()))
    }

    private func send(_ data: Data) {
        guard let ch = rfcommChannel, ch.isOpen() else {
            isConnected = false
            statusText = "Canal SPP fechado"
            return
        }
        var mutable = data
        let len = UInt16(mutable.count)
        let res = mutable.withUnsafeMutableBytes { ptr -> IOReturn in
            guard let base = ptr.baseAddress else { return kIOReturnBadArgument }
            return ch.writeAsync(base, length: len, refcon: nil)
        }
        if res != kIOReturnSuccess {
            lastLog = "Erro ao enviar comando (\(res))"
            if !ch.isOpen() {
                rfcommChannel = nil
                isConnected = false
                statusText = "Canal SPP fechado"
            }
        }
    }

    // MARK: - IOBluetoothRFCOMMChannelDelegate

    nonisolated func rfcommChannelOpenComplete(_ rfcommChannel: IOBluetoothRFCOMMChannel!, status error: IOReturn) {
        Task { @MainActor [weak self] in
            guard let self else { return }
            self.isConnecting = false
            self.pendingChannel = nil
            if error == kIOReturnSuccess, let ch = rfcommChannel, ch.isOpen() {
                self.rfcommChannel = ch
                self.isConnected = true
                self.statusText = "Conectado (RFCOMM ch \(ch.getID()))"
                self.startPollingIfNeeded()
                self.refreshAll()
            } else {
                self.rfcommChannel = nil
                self.isConnected = false
                self.statusText = "Falha ao abrir canal SPP (\(error))"
            }
        }
    }

    nonisolated func rfcommChannelData(_ rfcommChannel: IOBluetoothRFCOMMChannel!, data dataPointer: UnsafeMutableRawPointer!, length dataLength: Int) {
        guard let dataPointer, dataLength > 0 else { return }
        let chunk = Data(bytes: dataPointer, count: dataLength)
        Task { @MainActor [weak self] in
            self?.handleIncomingData(chunk)
        }
    }

    nonisolated func rfcommChannelClosed(_ rfcommChannel: IOBluetoothRFCOMMChannel!) {
        Task { @MainActor [weak self] in
            self?.pendingChannel = nil
            self?.rfcommChannel = nil
            self?.isConnecting = false
            self?.isConnected = false
            self?.statusText = "Conexão encerrada"
        }
    }

    private func handleIncomingData(_ data: Data) {
        let packets = parser.feed(data)
        for pkt in packets {
            let isCommand = (pkt.flags & 0x80) != 0
            if pkt.opcode == 0x02, !isCommand, pkt.payload.count >= 2, pkt.payload[0] == 0x00 {
                let fields = RCSPProtocol.parseInfoFields(pkt.payload.subdata(in: 2..<pkt.payload.count))
                applyInfoFields(fields, batteryKey: 0x07)
            } else if pkt.opcode == 0x0E, isCommand, pkt.payload.count >= 1 {
                let fields = RCSPProtocol.parseInfoFields(pkt.payload.subdata(in: 1..<pkt.payload.count))
                applyInfoFields(fields, batteryKey: 0x00)
            } else if pkt.opcode == 0xF3, !isCommand, pkt.payload.count >= 2, pkt.payload[0] == 0x00 {
                let records = RCSPProtocol.parseConfigRecords(pkt.payload.subdata(in: 2..<pkt.payload.count))
                applyConfigRecords(records)
            } else if pkt.opcode == 0xF1, isCommand, pkt.payload.count >= 1 {
                let records = RCSPProtocol.parseConfigRecords(pkt.payload.subdata(in: 1..<pkt.payload.count))
                applyConfigRecords(records)
            } else if pkt.opcode == 0xF2, !isCommand, pkt.payload.count >= 1, pkt.payload[0] != 0x00 {
                lastLog = String(format: "Configuração rejeitada (0x%02X)", pkt.payload[0])
                sendReadConfig(0x0007)
                sendReadConfig(0x0002)
                sendReadConfig(0x002F)
            }
        }
    }

    private func applyInfoFields(_ fields: [UInt8: Data], batteryKey: UInt8) {
        if let nameData = fields[0x00], let str = String(data: nameData, encoding: .utf8), !str.isEmpty {
            deviceName = str
        }
        if let fwData = fields[0x01], let ver = RCSPProtocol.decodeVersion(fwData) {
            firmwareVersion = ver
        }
        if let idData = fields[0x03], idData.count == 4 {
            let vid = (UInt16(idData[0]) << 8) | UInt16(idData[1])
            let pid = (UInt16(idData[2]) << 8) | UInt16(idData[3])
            vidPidText = String(format: "0x%04X / 0x%04X", vid, pid)
        }
        if let bat = fields[batteryKey], !bat.isEmpty {
            if bat.count >= 1 { leftBattery = BatteryLevel.decode(bat[0]) }
            if bat.count >= 2 { rightBattery = BatteryLevel.decode(bat[1]) }
            if bat.count >= 3 { caseBattery = BatteryLevel.decode(bat[2]) }
        }
    }

    private func applyConfigRecords(_ records: [UInt16: Data]) {
        if let eqData = records[0x0007], let raw = eqData.first, let preset = EqPreset(rawValue: raw) {
            selectedEq = preset
        }
        if let latData = records[0x002F], let raw = latData.first {
            lowLatencyEnabled = (raw != 0)
        }
        if let gData = records[0x0002], gData.count % 3 == 0 {
            var updated = gestures
            for idx in stride(from: 0, to: gData.count, by: 3) {
                if let gType = GestureType(rawValue: gData[idx]) {
                    let left = GestureAction(rawValue: gData[idx + 1]) ?? .unassigned
                    let right = GestureAction(rawValue: gData[idx + 2]) ?? .unassigned
                    updated[gType] = (left, right)
                }
            }
            gestures = updated
        }
    }
}
