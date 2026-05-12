import SwiftUI

@main
struct AutoBiogApp: App {
    @ObservedObject var appManager = AppManager.shared
    
    var body: some Scene {
        WindowGroup {
            if appManager.isLoggedIn {
                TabBarView()
            } else {
                AuthView()
            }
        }
    }
}
