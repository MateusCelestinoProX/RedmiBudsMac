import Foundation

struct RcspPacket {
    let flags: UInt8
    let opcode: UInt8
    let payload: Data
}

enum EqPreset: UInt8, CaseIterable, Identifiable {
    case balanced = 0
    case enhanceBass = 5
    case enhanceTreble = 6
    case enhanceVoice = 1
    case enhanceVolume = 7

    var id: UInt8 { rawValue }

    var title: String {
        switch self {
        case .balanced: return "Som balanceado"
        case .enhanceBass: return "Aprimorar graves"
        case .enhanceTreble: return "Aprimorar agudos"
        case .enhanceVoice: return "Melhorar voz"
        case .enhanceVolume: return "Aumentar volume"
        }
    }

    var subtitle: String {
        switch self {
        case .balanced: return "Resposta neutra de fábrica"
        case .enhanceBass: return "Reforço de sub-graves e punch"
        case .enhanceTreble: return "Mais brilho e definição vocal"
        case .enhanceVoice: return "Foco em médios para podcasts/chamadas"
        case .enhanceVolume: return "Ganho dinâmico elevado"
        }
    }

    var icon: String {
        switch self {
        case .balanced: return "slider.horizontal.3"
        case .enhanceBass: return "speaker.wave.3.fill"
        case .enhanceTreble: return "sparkles"
        case .enhanceVoice: return "waveform"
        case .enhanceVolume: return "speaker.plus.fill"
        }
    }
}

enum GestureType: UInt8, CaseIterable, Identifiable {
    case doubleTap = 1
    case tripleTap = 2
    case longPress = 3
    case singleTap = 4

    var id: UInt8 { rawValue }

    var title: String {
        switch self {
        case .singleTap: return "Toque único"
        case .doubleTap: return "Toque duplo"
        case .tripleTap: return "Toque triplo"
        case .longPress: return "Manter pressionado"
        }
    }
}

enum GestureAction: UInt8, CaseIterable, Identifiable {
    case voiceAssistant = 0
    case playPause = 1
    case previousTrack = 2
    case nextTrack = 3
    case volumeUp = 4
    case volumeDown = 5
    case gameMode = 7
    case unassigned = 8

    var id: UInt8 { rawValue }

    var title: String {
        switch self {
        case .voiceAssistant: return "Assistente de voz"
        case .playPause: return "Reproduzir / Pausar"
        case .previousTrack: return "Faixa anterior"
        case .nextTrack: return "Próxima faixa"
        case .volumeUp: return "Aumentar volume"
        case .volumeDown: return "Diminuir volume"
        case .gameMode: return "Baixa latência"
        case .unassigned: return "Nenhuma ação"
        }
    }
}

struct BatteryLevel {
    let percent: Int
    let charging: Bool

    static func decode(_ raw: UInt8) -> BatteryLevel? {
        if raw == 0xFF { return nil }
        let charging = raw >= 128
        let pct = charging ? Int(raw) - 128 : Int(raw)
        guard (0...100).contains(pct) else { return nil }
        return BatteryLevel(percent: pct, charging: charging)
    }
}

enum RCSPProtocol {
    static let header = Data([0xFE, 0xDC, 0xBA])

    static func buildFrame(opcode: UInt8, counter: UInt8, payload: Data) -> Data {
        var body = Data([counter])
        body.append(payload)
        let len = UInt16(body.count)
        var frame = header
        frame.append(0xC4)
        frame.append(opcode)
        frame.append(UInt8((len >> 8) & 0xFF))
        frame.append(UInt8(len & 0xFF))
        frame.append(body)
        frame.append(0xEF)
        return frame
    }

    static func buildTargetInfoRequest(counter: UInt8) -> Data {
        buildFrame(opcode: 0x02, counter: counter, payload: Data([0xFF, 0xFF, 0xFF, 0xFF]))
    }

    static func buildReadConfig(configId: UInt16, counter: UInt8) -> Data {
        let payload = Data([UInt8((configId >> 8) & 0xFF), UInt8(configId & 0xFF)])
        return buildFrame(opcode: 0xF3, counter: counter, payload: payload)
    }

    static func buildWriteConfig(configId: UInt16, value: Data, counter: UInt8) -> Data {
        let length = UInt8(2 + value.count)
        var payload = Data([length, UInt8((configId >> 8) & 0xFF), UInt8(configId & 0xFF)])
        payload.append(value)
        return buildFrame(opcode: 0xF2, counter: counter, payload: payload)
    }

    static func buildSetEqProfile(_ profile: EqPreset, counter: UInt8) -> Data {
        buildWriteConfig(configId: 0x0007, value: Data([profile.rawValue]), counter: counter)
    }

    static func buildSetLowLatency(_ enabled: Bool, counter: UInt8) -> Data {
        buildWriteConfig(configId: 0x002F, value: Data([enabled ? 0x01 : 0x00]), counter: counter)
    }

    static func buildSetGesture(type: GestureType, isLeft: Bool, action: GestureAction, counter: UInt8) -> Data {
        let left: UInt8 = isLeft ? action.rawValue : 0xFF
        let right: UInt8 = isLeft ? 0xFF : action.rawValue
        return buildWriteConfig(configId: 0x0002, value: Data([type.rawValue, left, right]), counter: counter)
    }

    static func parseInfoFields(_ data: Data) -> [UInt8: Data] {
        var result: [UInt8: Data] = [:]
        var pos = 0
        while pos < data.count {
            let len = Int(data[pos])
            let end = pos + 1 + len
            guard len >= 1, end <= data.count else { break }
            let kind = data[pos + 1]
            result[kind] = data.subdata(in: (pos + 2)..<end)
            pos = end
        }
        return result
    }

    static func parseConfigRecords(_ data: Data) -> [UInt16: Data] {
        var result: [UInt16: Data] = [:]
        var pos = 0
        while pos < data.count {
            let len = Int(data[pos])
            let end = pos + 1 + len
            guard len >= 2, end <= data.count else { break }
            let configId = (UInt16(data[pos + 1]) << 8) | UInt16(data[pos + 2])
            result[configId] = data.subdata(in: (pos + 3)..<end)
            pos = end
        }
        return result
    }

    static func decodeVersion(_ data: Data) -> String? {
        guard data.count >= 2 else { return nil }
        return "\(data[0] >> 4).\(data[0] & 0x0F).\(data[1] >> 4).\(data[1] & 0x0F)"
    }
}

final class RcspStreamParser {
    private var buffer: [UInt8] = []

    func reset() {
        buffer.removeAll()
    }

    func feed(_ data: Data) -> [RcspPacket] {
        buffer.append(contentsOf: data)
        var packets: [RcspPacket] = []

        while true {
            guard let headerIdx = findHeader(in: buffer) else {
                if buffer.count > 2 {
                    buffer = Array(buffer.suffix(2))
                }
                break
            }
            if headerIdx > 0 {
                buffer.removeFirst(headerIdx)
            }
            guard buffer.count >= 8 else { break }

            let flags = buffer[3]
            let opcode = buffer[4]
            let payloadLen = (Int(buffer[5]) << 8) | Int(buffer[6])
            let totalLen = 7 + payloadLen + 1

            guard payloadLen <= 1024 else {
                buffer.removeFirst(min(3, buffer.count))
                continue
            }
            guard buffer.count >= totalLen else { break }

            if buffer[totalLen - 1] == 0xEF {
                let payload = Data(buffer[7..<(7 + payloadLen)])
                packets.append(RcspPacket(flags: flags, opcode: opcode, payload: payload))
                buffer.removeFirst(totalLen)
            } else {
                buffer.removeFirst(min(3, buffer.count))
            }
        }
        return packets
    }

    private func findHeader(in bytes: [UInt8]) -> Int? {
        guard bytes.count >= 3 else { return nil }
        for i in 0...(bytes.count - 3) {
            if bytes[i] == 0xFE && bytes[i + 1] == 0xDC && bytes[i + 2] == 0xBA {
                return i
            }
        }
        return nil
    }
}
