import Foundation

struct User: Codable {
    var username: String
    var password: String
    var lastLoginTime: Date
    var isWeek免登录: Bool
    var isDevice免登录: Bool
    var week免登录ExpireDate: Date?
}
