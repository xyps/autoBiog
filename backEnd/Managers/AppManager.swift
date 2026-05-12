import Foundation

class AppManager: ObservableObject {
    static let shared = AppManager()
    
    @Published var isLoggedIn = false
    @Published var currentUser: User?
    @Published var currentPage: PageType = .login
    
    enum PageType {
        case login
        case register
        case home
        case record
        case profile
    }
    
    private init() {
        checkAutoLogin()
    }
    
    func checkAutoLogin() {
        if let user = UserStorage.shared.checkAutoLogin() {
            currentUser = user
            isLoggedIn = true
            currentPage = .home
            AutoRecordService.shared.generateAutoRecordIfNeeded()
        }
    }
    
    func login(username: String, password: String, isWeek免登录: Bool, isDevice免登录: Bool) -> Bool {
        if let user = UserStorage.shared.login(username: username, password: password, isWeek免登录: isWeek免登录, isDevice免登录: isDevice免登录) {
            currentUser = user
            isLoggedIn = true
            currentPage = .home
            AutoRecordService.shared.generateAutoRecordIfNeeded()
            return true
        }
        return false
    }
    
    func register(username: String, password: String) -> Bool {
        return UserStorage.shared.register(username: username, password: password)
    }
    
    func logout() {
        if var user = currentUser {
            user.isWeek免登录 = false
            user.isDevice免登录 = false
            user.week免登录ExpireDate = nil
            UserStorage.shared.updateUser(user)
        }
        currentUser = nil
        isLoggedIn = false
        currentPage = .login
    }
    
    func navigateTo(page: PageType) {
        currentPage = page
    }
}
