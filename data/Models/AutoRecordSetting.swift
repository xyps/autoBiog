import Foundation

struct AutoRecordSetting: Codable {
    var isEnabled: Bool
    var trackedApps: [TrackedApp]
    var isImageQualityReduced: Bool
}

struct TrackedApp: Codable {
    var appName: String
    var recordText: String
}
