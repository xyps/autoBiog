import SwiftUI

struct ProfileView: View {
    @State private var showSettings = false
    @State private var showAutoRecordSettings = false
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color(hex: "#E0F7FA"), Color(hex: "#E8F5E9")]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 20) {
                VStack {
                    Image(systemName: "person.circle")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundColor(Color(hex: "#FF69B4"))
                    
                    Text(AppManager.shared.currentUser?.username ?? "用户")
                        .font(.title)
                        .foregroundColor(Color(hex: "#FF69B4"))
                        .fontWeight(.bold)
                }
                
                List {
                    Button(action: {
                        exportRecords()
                    }) {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                                .foregroundColor(Color(hex: "#FF69B4"))
                            Text("导出记录")
                                .foregroundColor(.black)
                        }
                    }
                    
                    Button(action: {
                        importRecords()
                    }) {
                        HStack {
                            Image(systemName: "square.and.arrow.down")
                                .foregroundColor(Color(hex: "#FF69B4"))
                            Text("读取记录")
                                .foregroundColor(.black)
                        }
                    }
                    
                    Button(action: {
                        showAutoRecordSettings = true
                    }) {
                        HStack {
                            Image(systemName: "autoplay")
                                .foregroundColor(Color(hex: "#FF69B4"))
                            Text("自动记录设置")
                                .foregroundColor(.black)
                        }
                    }
                    
                    Button(action: {
                        showSettings = true
                    }) {
                        HStack {
                            Image(systemName: "gear")
                                .foregroundColor(Color(hex: "#FF69B4"))
                            Text("设置")
                                .foregroundColor(.black)
                        }
                    }
                    
                    Button(action: {
                        AppManager.shared.logout()
                    }) {
                        HStack {
                            Image(systemName: "log.out")
                                .foregroundColor(.red)
                            Text("退出登录")
                                .foregroundColor(.red)
                        }
                    }
                }
                .listStyle(.plain)
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
            .sheet(isPresented: $showAutoRecordSettings) {
                AutoRecordSettingsView()
            }
        }
    }
    
    private func exportRecords() {
        if let url = RecordStorage.shared.exportToCSV() {
            let activityVC = UIActivityViewController(activityItems: [url], applicationActivities: nil)
            UIApplication.shared.windows.first?.rootViewController?.present(activityVC, animated: true)
        }
    }
    
    private func importRecords() {
        let alert = UIAlertController(title: "导入记录", message: "请选择CSV文件", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default) { _ in
        })
        UIApplication.shared.windows.first?.rootViewController?.present(alert, animated: true)
    }
}

struct SettingsView: View {
    @State private var newPassword = ""
    @State private var confirmPassword = ""
    @State private var autoLoginDays = 7
    @State private var isImageQualityReduced = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("设置")
                .font(.title)
                .foregroundColor(Color(hex: "#FF69B4"))
                .fontWeight(.bold)
            
            Section(header: Text("更改密码").foregroundColor(Color(hex: "#FF69B4"))) {
                SecureField("新密码", text: $newPassword)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(12)
                
                SecureField("确认密码", text: $confirmPassword)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(12)
                
                Button(action: {
                    if newPassword == confirmPassword, let user = AppManager.shared.currentUser {
                        var updatedUser = user
                        updatedUser.password = newPassword
                        UserStorage.shared.updateUser(updatedUser)
                    }
                }) {
                    Text("保存密码")
                        .foregroundColor(Color(hex: "#FF69B4"))
                }
            }
            
            Section(header: Text("免登录时间").foregroundColor(Color(hex: "#FF69B4"))) {
                Picker(selection: $autoLoginDays, label: Text("免登录天数")) {
                    ForEach(1...30, id: \.self) { day in
                        Text("\(day)天")
                    }
                }
            }
            
            Section(header: Text("图片设置").foregroundColor(Color(hex: "#FF69B4"))) {
                Toggle("降帧保存图片", isOn: $isImageQualityReduced)
                    .foregroundColor(Color(hex: "#FF69B4"))
            }
            
            Spacer()
            
            Button(action: {
                dismiss()
            }) {
                Text("关闭")
                    .foregroundColor(Color(hex: "#FF69B4"))
                    .padding()
            }
        }
        .padding()
        .background(Color.white.opacity(0.95))
    }
    
    private func dismiss() {
        UIApplication.shared.windows.first?.rootViewController?.presentedViewController?.dismiss(animated: true)
    }
}

struct AutoRecordSettingsView: View {
    @State private var isEnabled = false
    @State private var trackedApps: [TrackedApp] = []
    @State private var selectedApps: [String] = []
    @State private var recordText = "我今天学习了X时间"
    
    private let allApps = AutoRecordService.shared.getInstalledApps()
    
    var body: some View {
        VStack(spacing: 20) {
            Text("自动记录设置")
                .font(.title)
                .foregroundColor(Color(hex: "#FF69B4"))
                .fontWeight(.bold)
            
            Toggle("开启自动记录", isOn: $isEnabled)
                .foregroundColor(Color(hex: "#FF69B4"))
            
            Section(header: Text("选择应用").foregroundColor(Color(hex: "#FF69B4"))) {
                ScrollView {
                    VStack {
                        ForEach(allApps, id: \.self) { app in
                            Button(action: {
                                if let index = selectedApps.firstIndex(of: app) {
                                    selectedApps.remove(at: index)
                                } else {
                                    selectedApps.append(app)
                                }
                            }) {
                                HStack {
                                    Image(systemName: selectedApps.contains(app) ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(Color(hex: "#FF69B4"))
                                    Text(app)
                                        .foregroundColor(.black)
                                }
                            }
                        }
                    }
                }
            }
            
            Section(header: Text("记录文字").foregroundColor(Color(hex: "#FF69B4"))) {
                TextField("记录模板", text: $recordText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(12)
                    .placeholder("使用 X 作为时长占位符")
            }
            
            Button(action: {
                saveSettings()
                dismiss()
            }) {
                Text("保存设置")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(hex: "#FF69B4"))
                    .cornerRadius(12)
            }
            
            Button(action: {
                dismiss()
            }) {
                Text("关闭")
                    .foregroundColor(Color(hex: "#FF69B4"))
                    .padding()
            }
        }
        .padding()
        .background(Color.white.opacity(0.95))
        .onAppear {
            loadSettings()
        }
    }
    
    private func loadSettings() {
        let settings = SettingsStorage.shared.getSettings()
        isEnabled = settings.isEnabled
        trackedApps = settings.trackedApps
        selectedApps = trackedApps.map { $0.appName }
        if let firstApp = trackedApps.first {
            recordText = firstApp.recordText
        }
    }
    
    private func saveSettings() {
        let newTrackedApps = selectedApps.map { TrackedApp(appName: $0, recordText: recordText) }
        let settings = AutoRecordSetting(isEnabled: isEnabled, trackedApps: newTrackedApps, isImageQualityReduced: false)
        SettingsStorage.shared.updateSettings(settings)
    }
    
    private func dismiss() {
        UIApplication.shared.windows.first?.rootViewController?.presentedViewController?.dismiss(animated: true)
    }
}
