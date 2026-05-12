import Foundation

enum WeatherType: String, Codable, CaseIterable {
    case 晴天 = "晴天"
    case 阴天 = "阴天"
    case 下雨 = "下雨"
    case 下雪 = "下雪"
    case 大风 = "大风"
    
    func icon() -> String {
        switch self {
        case .晴天: return "☀️"
        case .阴天: return "☁️"
        case .下雨: return "🌧️"
        case .下雪: return "❄️"
        case .大风: return "💨"
        }
    }
}
