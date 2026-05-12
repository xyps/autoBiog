import Foundation

class UserStorage {
    static let shared = UserStorage()
    private let fileName = "users.csv"
    
    private var users: [User] = []
    
    private init() {
        loadUsers()
    }
    
    private func getFilePath() -> URL {
        let documentsDir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDir.appendingPathComponent(fileName)
    }
    
    private func loadUsers() {
        let path = getFilePath()
        guard let data = try? Data(contentsOf: path),
              let content = String(data: data, encoding: .utf8) else {
            return
        }
        let lines = content.components(separatedBy: .newlines).filter { !$0.isEmpty }
        for line in lines.dropFirst() {
            let parts = line.components(separatedBy: ",")
            if parts.count >= 6 {
                let username = parts[0]
                let password = parts[1]
                let lastLoginTime = Date(timeIntervalSince1970: Double(parts[2]) ?? 0)
                let isWeek免登录 = parts[3] == "true"
                let isDevice免登录 = parts[4] == "true"
                let week免登录ExpireDate = parts[5].isEmpty ? nil : Date(timeIntervalSince1970: Double(parts[5]) ?? 0)
                users.append(User(username: username, password: password, lastLoginTime: lastLoginTime, isWeek免登录: isWeek免登录, isDevice免登录: isDevice免登录, week免登录ExpireDate: week免登录ExpireDate))
            }
        }
    }
    
    private func saveUsers() {
        let path = getFilePath()
        var content = "username,password,lastLoginTime,isWeek免登录,isDevice免登录,week免登录ExpireDate\n"
        for user in users {
            let expireDate = user.week免登录ExpireDate?.timeIntervalSince1970 ?? 0
            content += "\(user.username),\(user.password),\(user.lastLoginTime.timeIntervalSince1970),\(user.isWeek免登录),\(user.isDevice免登录),\(expireDate)\n"
        }
        try? content.write(to: path, atomically: true, encoding: .utf8)
    }
    
    func register(username: String, password: String) -> Bool {
        if users.contains(where: { $0.username == username }) {
            return false
        }
        let user = User(username: username, password: password, lastLoginTime: Date(), isWeek免登录: false, isDevice免登录: false, week免登录ExpireDate: nil)
        users.append(user)
        saveUsers()
        return true
    }
    
    func login(username: String, password: String, isWeek免登录: Bool, isDevice免登录: Bool) -> User? {
        guard var user = users.first(where: { $0.username == username && $0.password == password }) else {
            return nil
        }
        user.lastLoginTime = Date()
        user.isWeek免登录 = isWeek免登录
        user.isDevice免登录 = isDevice免登录
        if isWeek免登录 {
            user.week免登录ExpireDate = Calendar.current.date(byAdding: .weekOfYear, value: 1, to: Date())
        } else {
            user.week免登录ExpireDate = nil
        }
        if let index = users.firstIndex(where: { $0.username == username }) {
            users[index] = user
        }
        saveUsers()
        return user
    }
    
    func checkAutoLogin() -> User? {
        for user in users {
            if user.isDevice免登录 {
                return user
            }
            if user.isWeek免登录, let expireDate = user.week免登录ExpireDate, expireDate > Date() {
                return user
            }
        }
        return nil
    }
    
    func updateUser(_ user: User) {
        if let index = users.firstIndex(where: { $0.username == user.username }) {
            users[index] = user
            saveUsers()
        }
    }
}
