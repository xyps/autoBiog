import SwiftUI

struct AuthView: View {
    @State private var isLoginMode = true
    @State private var username = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var isWeek免登录 = false
    @State private var isDevice免登录 = false
    @State private var errorMessage = ""
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color(hex: "#FFE4E1"), Color(hex: "#E0F7FA"), Color(hex: "#E8F5E9")]), startPoint: .top, endPoint: .bottom)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 20) {
                Image(systemName: "sparkles")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(Color(hex: "#FF69B4"))
                
                Text("autoBiog")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(Color(hex: "#FF69B4"))
                
                VStack(spacing: 16) {
                    TextField("用户名", text: $username)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal, 20)
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(12)
                    
                    SecureField("密码", text: $password)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal, 20)
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(12)
                    
                    if !isLoginMode {
                        SecureField("确认密码", text: $confirmPassword)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding(.horizontal, 20)
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(12)
                    }
                    
                    if isLoginMode {
                        HStack {
                            Toggle("本周免登录", isOn: $isWeek免登录)
                                .foregroundColor(Color(hex: "#FF69B4"))
                            
                            Toggle("本设备免登录", isOn: $isDevice免登录)
                                .foregroundColor(Color(hex: "#FF69B4"))
                        }
                        .padding(.horizontal, 20)
                    }
                }
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                Button(action: {
                    errorMessage = ""
                    if isLoginMode {
                        if username.isEmpty || password.isEmpty {
                            errorMessage = "请输入用户名和密码"
                            return
                        }
                        if !AppManager.shared.login(username: username, password: password, isWeek免登录: isWeek免登录, isDevice免登录: isDevice免登录) {
                            errorMessage = "用户名或密码错误"
                        }
                    } else {
                        if username.isEmpty || password.isEmpty {
                            errorMessage = "请输入用户名和密码"
                            return
                        }
                        if password != confirmPassword {
                            errorMessage = "两次密码不一致"
                            return
                        }
                        if !AppManager.shared.register(username: username, password: password) {
                            errorMessage = "用户名已存在"
                        } else {
                            isLoginMode = true
                            username = ""
                            password = ""
                            confirmPassword = ""
                        }
                    }
                }) {
                    Text(isLoginMode ? "登录" : "注册")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(hex: "#FF69B4"))
                        .cornerRadius(12)
                        .padding(.horizontal, 20)
                }
                
                Button(action: {
                    isLoginMode.toggle()
                    errorMessage = ""
                }) {
                    Text(isLoginMode ? "还没有账号？立即注册" : "已有账号？立即登录")
                        .foregroundColor(Color(hex: "#FF69B4"))
                        .font(.footnote)
                }
            }
            .padding()
        }
    }
}
