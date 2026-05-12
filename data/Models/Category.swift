import Foundation

enum Category: String, Codable, CaseIterable {
    case 默认 = "默认"
    case 工作日 = "工作日"
    case 节假日 = "节假日"
    case 旅游 = "旅游"
    case 备考 = "备考"
    case 大事件 = "大事件"
    case 恋爱 = "恋爱"
    case 家人 = "家人"
    
    func color() -> String {
        switch self {
        case .默认: return "#F5F5F5"
        case .工作日: return "#E3F2FD"
        case .节假日: return "#FFF3E0"
        case .旅游: return "#E8F5E9"
        case .备考: return "#FCE4EC"
        case .大事件: return "#EDE7F6"
        case .恋爱: return "#FCE4EC"
        case .家人: return "#E0F7FA"
        }
    }
    
    func dotColor() -> String {
        switch self {
        case .默认: return "#BDBDBD"
        case .工作日: return "#64B5F6"
        case .节假日: return "#FFB74D"
        case .旅游: return "#81C784"
        case .备考: return "#F48FB1"
        case .大事件: return "#CE93D8"
        case .恋爱: return "#EC407A"
        case .家人: return "#4DD0E1"
        }
    }
}
