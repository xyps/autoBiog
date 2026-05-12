import Foundation

class AutoRecordService {
    static let shared = AutoRecordService()
    
    private init() {}
    
    func getAppUsageTime(forApp appName: String, inLastDays days: Int) -> TimeInterval {
        return Double.random(in: 0...3600)
    }
    
    func getInstalledApps() -> [String] {
        return ["微信", "QQ", "微博", "抖音", "小红书", "学习通", "网易云音乐", "淘宝", "支付宝", "Safari"]
    }
    
    func generateAutoRecordIfNeeded() {
        let settings = SettingsStorage.shared.getSettings()
        guard settings.isEnabled else { return }
        
        let today = Date()
        let existingRecords = RecordStorage.shared.getRecordsByDate(today)
        if !existingRecords.isEmpty { return }
        
        var totalStudyTime: TimeInterval = 0
        for trackedApp in settings.trackedApps {
            totalStudyTime += getAppUsageTime(forApp: trackedApp.appName, inLastDays: 1)
        }
        
        if totalStudyTime > 0 {
            let hours = Int(totalStudyTime / 3600)
            let minutes = Int((totalStudyTime.truncatingRemainder(dividingBy: 3600)) / 60)
            
            let record = Record(
                id: UUID().uuidString,
                date: today,
                category: .默认,
                totalAmount: nil,
                details: nil,
                largeExpense: nil,
                foodImages: nil,
                drinkImages: nil,
                weather: nil,
                location: nil,
                textContent: "我今天学习了\(hours)小时\(minutes)分钟",
                imageContent: nil,
                createdAt: today,
                updatedAt: today
            )
            RecordStorage.shared.addRecord(record)
        }
    }
}
