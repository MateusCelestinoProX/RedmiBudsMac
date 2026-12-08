import CoreAudio
import Foundation

enum AudioGuard {
    static func currentDefaultInputName() -> String? {
        guard let deviceId = currentDefaultInputId() else { return nil }
        return deviceName(for: deviceId)
    }

    private static func currentDefaultInputId() -> AudioDeviceID? {
        var deviceId = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultInputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        let status = AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &size, &deviceId)
        guard status == noErr, deviceId != kAudioObjectUnknown else { return nil }
        return deviceId
    }

    @discardableResult
    static func lockBuiltInMicrophone() -> Bool {
        let currentId = currentDefaultInputId()
        if let currentId, isBuiltInDevice(currentId) {
            return true
        }
        var propSize: UInt32 = 0
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDevices,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        guard AudioObjectGetPropertyDataSize(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &propSize) == noErr else {
            return false
        }
        let count = Int(propSize) / MemoryLayout<AudioDeviceID>.size
        var devices = [AudioDeviceID](repeating: 0, count: count)
        guard AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &addr, 0, nil, &propSize, &devices) == noErr else {
            return false
        }

        for dev in devices {
            guard hasInputStreams(dev),
                  let name = deviceName(for: dev),
                  isBuiltInDevice(dev) || name.localizedCaseInsensitiveContains("MacBook") else {
                continue
            }
            if currentId == dev { return true }
            var devId = dev
            var defAddr = AudioObjectPropertyAddress(
                mSelector: kAudioHardwarePropertyDefaultInputDevice,
                mScope: kAudioObjectPropertyScopeGlobal,
                mElement: kAudioObjectPropertyElementMain
            )
            let status = AudioObjectSetPropertyData(
                AudioObjectID(kAudioObjectSystemObject),
                &defAddr,
                0,
                nil,
                UInt32(MemoryLayout<AudioDeviceID>.size),
                &devId
            )
            if status == noErr { return true }
        }
        return false
    }

    private static func hasInputStreams(_ dev: AudioDeviceID) -> Bool {
        var inAddr = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyStreams,
            mScope: kAudioObjectPropertyScopeInput,
            mElement: kAudioObjectPropertyElementMain
        )
        var inSize: UInt32 = 0
        AudioObjectGetPropertyDataSize(dev, &inAddr, 0, nil, &inSize)
        return inSize > 0
    }

    private static func isBuiltInDevice(_ dev: AudioDeviceID) -> Bool {
        var transport: UInt32 = 0
        var size = UInt32(MemoryLayout<UInt32>.size)
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyTransportType,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        let status = AudioObjectGetPropertyData(dev, &addr, 0, nil, &size, &transport)
        return status == noErr && transport == kAudioDeviceTransportTypeBuiltIn
    }

    private static func deviceName(for dev: AudioDeviceID) -> String? {
        var nameRef: Unmanaged<CFString>?
        var size = UInt32(MemoryLayout<Unmanaged<CFString>?>.size)
        var addr = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyDeviceNameCFString,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        let status = withUnsafeMutablePointer(to: &nameRef) {
            AudioObjectGetPropertyData(dev, &addr, 0, nil, &size, $0)
        }
        guard status == noErr, let name = nameRef?.takeRetainedValue() else { return nil }
        return name as String
    }
}
