import Foundation
import ProtocolTokenGenerator

public enum DeviceProfileEncoder {
    public static func encodeJSON(_ dictionary: [String: Any]) -> String? {
        guard let data = try? JSONSerialization.data(withJSONObject: dictionary, options: []) else { return nil }
        return String(data: data, encoding: .utf8)
    }

    public static func hardwareModel() -> String {
        var systemInfo = utsname()
        uname(&systemInfo)
        return withUnsafePointer(to: &systemInfo.machine) {
            $0.withMemoryRebound(to: CChar.self, capacity: 1) { String(cString: $0) }
        }
    }

    public static func devicePayload() -> String {
        var deviceInfo: [String: Any] = [:]
        deviceInfo[ProtocolTokenGenerator.generateProtocolToken() + "ua"] = hardwareModel()
        return encodeJSON(deviceInfo) ?? ""
    }
}
