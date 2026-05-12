import Foundation

class SettingsStorage {
    static let shared = SettingsStorage()
    private let fileName = "settings.json"
    
    private var settings: AutoRecordSetting
    
    private init() {
        settings = loadSettings()
    }
    
    private func getFilePath() -> URL {
        let documentsDir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDir.appendingPathComponent(fileName)
    }
    
    private func loadSettings() -> AutoRecordSetting {
        let path = getFilePath()
        guard let data = try? Data(contentsOf: path),
              let settings = try? JSONDecoder().decode(AutoRecordSetting.self, from: data) else {
            return AutoRecordSetting(isEnabled: false, trackedApps: [], isImageQualityReduced: false)
        }
        return settings
    }
    
    private func saveSettings() {
        let path = getFilePath()
        if let data = try? JSONEncoder().encode(settings) {
            try? data.write(to: path)
        }
    }
    
    func getSettings() -> AutoRecordSetting {
        return settings
    }
    
    func updateSettings(_ newSettings: AutoRecordSetting) {
        settings = newSettings
        saveSettings()
    }
}
