
//
//  LoginView.swift
//  ai-demo-test
//
//  潮玩盲盒平台登录页面 - 100% 还原 index.html 设计
//

import SwiftUI

struct Login03: View {
    @State private var phoneOrEmail: String = ""
    @State private var password: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var agreedToTerms: Bool = false
    @State private var isLoggedIn: Bool = false
    @FocusState private var focusedField: Field?

    enum Field: Hashable {
        case phoneOrEmail
        case password
    }

    private let primaryColor = Color(red: 244/255, green: 37/255, blue: 140/255)
    private let backgroundDark = Color(red: 24/255, green: 17/255, blue: 20/255)
    private let white10 = Color.white.opacity(0.1)
    private let white30 = Color.white.opacity(0.3)
    private let white40 = Color.white.opacity(0.4)
    private let white60 = Color.white.opacity(0.6)

    var body: some View {
        ZStack {
            if isLoggedIn {
                // 已登录，显示首页
                Home01()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .identity
                    ))
            } else {
                // 未登录，显示登录页面
                loginViewContent
                    .ignoresSafeArea(.all)
            }
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - 登录页面内容
    private var loginViewContent: some View {
        ZStack {
            // 网格渐变背景
            MeshGradientBackground()

            VStack(spacing: 0) {
                // 顶部导航栏
                topNavigationBar

                // 头部Mascot图片
                mascotImageSection

                // 标题区域
                titleSection

                // 表单区域
                formSection
                    .padding(.top, 24)

                // 登录按钮
                loginButton
                    .padding(.top, 20)
                    .padding(.bottom, 16)

                // 社交登录区域
                socialLoginSection

                // 协议条款
                agreementSection
                    .padding(.top, 16)

                Spacer()
            }
            .padding(.horizontal, 24)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            // 点击空白区域收起键盘
            focusedField = nil
        }
    }

    // MARK: - 顶部导航栏
    private var topNavigationBar: some View {
        HStack {
            // 关闭按钮
            Button(action: {}) {
                Image(systemName: "xmark")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(white10)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            }

            Spacer()

            // 注册链接
            Button(action: {}) {
                Text("注册")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(primaryColor)
            }
        }
        .padding(.top, 16)
    }

    // MARK: - Mascot图片区域
    private var mascotImageSection: some View {
        ZStack {
            // 模糊光晕
            Circle()
                .fill(primaryColor.opacity(0.2))
                .blur(radius: 60)
                .frame(width: 200, height: 200)

            // 3D玩具角色图片
            AsyncImage(url: URL(string: "https://lh3.googleusercontent.com/aida-public/AB6AXuAUb855jgrmd6jRg9XQqqIarsyQaDR8E0HlTtfa4wrkKwrbHmpWtQprUmKX3gIOg6xwSdiZ6DVMqJ3i-62RbaqxRJ2Nu8fiYMvDP5YnWU2DwjoSah6NN9XTfoq8XrAaKrKAX_Fu-JzMxmLSsE-7OPkLMDVaXkXwIZJCfkjn5KjEP0iTv-CAe4eLnFY0GAq6_qBePtcPrKX-6l84HsAHBdYpiHPHURFEST_h2-45gfWjUnWpiJJBwq66rOAitg6J-4tdmtuQJtmSSTA")) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                Color.clear
            }
            .frame(width: 200, height: 200)
            .mask {
                Circle()
                    .fill(
                        RadialGradient(
                            gradient: Gradient(colors: [.black, .black, .black.opacity(0.6), .clear]),
                            center: .center,
                            startRadius: 0,
                            endRadius: 150
                        )
                    )
            }
        }
        .padding(.top, 4)
        .padding(.bottom, 16)
    }

    // MARK: - 标题区域
    private var titleSection: some View {
        VStack(spacing: 4) {
            Text("欢迎回来")
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.white)

            Text("开启你的潮玩之旅")
                .font(.system(size: 14))
                .foregroundColor(white60)
        }
    }

    // MARK: - 表单区域
    private var formSection: some View {
        VStack(spacing: 12) {
            // 手机号/邮箱输入框
            HStack(spacing: 12) {
                Image(systemName: "person.fill")
                    .font(.system(size: 20))
                    .foregroundColor(white40)

                TextField("手机号 / 邮箱", text: $phoneOrEmail)
                    .font(.system(size: 16))
                    .foregroundColor(.white)
                    .accentColor(primaryColor)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .focused($focusedField, equals: .phoneOrEmail)

                Spacer()
            }
            .padding(.horizontal, 20)
            .frame(height: 50)
            .background(
                RoundedRectangle(cornerRadius: 25)
                    .fill(white10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 25)
                            .strokeBorder(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 25)
                    .strokeBorder(primaryColor.opacity(isFocused ? 1 : 0), lineWidth: 2)
            )
            .onTapGesture {
                focusedField = .phoneOrEmail
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }

            // 密码输入框
            HStack(spacing: 12) {
                Image(systemName: "lock.fill")
                    .font(.system(size: 20))
                    .foregroundColor(white40)

                if isPasswordVisible {
                    TextField("请输入密码", text: $password)
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                        .accentColor(primaryColor)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .focused($focusedField, equals: .password)
                } else {
                    SecureField("请输入密码", text: $password)
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                        .accentColor(primaryColor)
                        .focused($focusedField, equals: .password)
                }

                Spacer()

                Button(action: {
                    isPasswordVisible.toggle()
                }) {
                    Image(systemName: isPasswordVisible ? "visibility_off" : "visibility")
                        .font(.system(size: 20))
                        .foregroundColor(white40)
                }
            }
            .padding(.horizontal, 20)
            .frame(height: 50)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(white10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .strokeBorder(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
            .onTapGesture {
                focusedField = .password
            }

            // 忘记密码
            HStack {
                Spacer()
                Button(action: {}) {
                    Text("忘记密码？")
                        .font(.system(size: 14))
                        .foregroundColor(white40)
                }
            }
            .padding(.horizontal, 8)
        }
        .padding(.horizontal, 24)
    }

    // MARK: - 登录按钮
    private var loginButton: some View {
        Button(action: {
            // 添加触觉反馈
            UIImpactFeedbackGenerator(style: .medium).impactOccurred()

            // 先收起键盘
            focusedField = nil

            // 延迟执行页面跳转，确保键盘完全收起
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                    isLoggedIn = true
                }
            }
        }) {
            Text("登录")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(primaryColor)
                )
                .shadow(color: primaryColor.opacity(0.4), radius: 20, x: 0, y: 10)
        }
        .padding(.horizontal, 24)
        .buttonStyle(BouncyButtonStyle())
    }

    // MARK: - 社交登录区域
    private var socialLoginSection: some View {
        VStack(spacing: 12) {
            // 分隔线
            HStack(spacing: 16) {
                Rectangle()
                    .fill(Color.white.opacity(0.1))
                    .frame(height: 1)

                Text("其他方式登录")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(Color.white.opacity(0.3))
                    .tracking(1)

                Rectangle()
                    .fill(Color.white.opacity(0.1))
                    .frame(height: 1)
            }
            .padding(.horizontal, 24)

            // 社交登录按钮
            HStack(spacing: 24) {
                // 微信按钮
                SocialLoginButton(iconColor: Color(red: 7/255, green: 193/255, blue: 96/255))

                // 微博按钮
                SocialLoginButton(iconColor: Color(red: 18/255, green: 183/255, blue: 245/255))
            }
        }
    }

    // MARK: - 协议条款
    private var agreementSection: some View {
        HStack(spacing: 6) {
            Button(action: { agreedToTerms.toggle() }) {
                ZStack {
                    Circle()
                        .strokeBorder(Color.white.opacity(0.2), lineWidth: 1)
                        .frame(width: 14, height: 14)

                    if agreedToTerms {
                        Circle()
                            .fill(primaryColor)
                            .frame(width: 14, height: 14)
                            .overlay(
                                Image(systemName: "checkmark")
                                    .font(.system(size: 8, weight: .bold))
                                    .foregroundColor(.white)
                            )
                    }
                }
            }

            Text("我已阅读并同意 ")
                .font(.system(size: 9))
                .foregroundColor(Color.white.opacity(0.3))

            Text("用户协议")
                .font(.system(size: 9))
                .foregroundColor(Color.white.opacity(0.5))

            Text("与")
                .font(.system(size: 9))
                .foregroundColor(Color.white.opacity(0.3))

            Text("隐私政策")
                .font(.system(size: 9))
                .foregroundColor(Color.white.opacity(0.5))
        }
    }

    // MARK: - 焦点状态
    private var isFocused: Bool {
        // 简化处理，实际可根据需求扩展
        return !phoneOrEmail.isEmpty
    }
}

// MARK: - 网格渐变背景
struct MeshGradientBackground: View {
    private let primaryColor = Color(red: 244/255, green: 37/255, blue: 140/255)
    private let backgroundDark = Color(red: 24/255, green: 17/255, blue: 20/255)

    var body: some View {
        ZStack {
            // 深色背景
            backgroundDark
                .ignoresSafeArea()

            // 左上角渐变
            RadialGradient(
                gradient: Gradient(colors: [primaryColor.opacity(0.15), .clear]),
                center: .topLeading,
                startRadius: 0,
                endRadius: 400
            )
            .ignoresSafeArea()

            // 右下角渐变
            RadialGradient(
                gradient: Gradient(colors: [primaryColor.opacity(0.1), .clear]),
                center: .bottomTrailing,
                startRadius: 0,
                endRadius: 400
            )
            .ignoresSafeArea()

            // 底部装饰光晕
            Circle()
                .fill(primaryColor.opacity(0.2))
                .blur(radius: 120)
                .frame(width: 256, height: 256)
                .offset(x: -80, y: 100)
                .blendMode(.screen)
        }
    }
}

// MARK: - 社交登录按钮
struct SocialLoginButton: View {
    let iconColor: Color

    var body: some View {
        Button(action: {}) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.05))
                    .frame(width: 44, height: 44)
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )

                // 根据颜色显示不同图标
                if iconColor == Color(red: 7/255, green: 193/255, blue: 96/255) {
                    // 微信图标
                    微信Icon()
                        .frame(width: 20, height: 20)
                        .foregroundColor(iconColor)
                } else {
                    // 微博图标
                    微博Icon()
                        .frame(width: 20, height: 20)
                        .foregroundColor(iconColor)
                }
            }
        }
    }
}

// MARK: - 微信图标
struct 微信Icon: View {
    var body: some View {
        Path { path in
            path.move(to: CGPoint(x: 8, y: 11))
            path.addCurve(to: CGPoint(x: 8.5, y: 12), control1: CGPoint(x: 8.2, y: 11.3), control2: CGPoint(x: 8.3, y: 11.7))
            path.addCurve(to: CGPoint(x: 9, y: 13), control1: CGPoint(x: 8.7, y: 12.3), control2: CGPoint(x: 8.8, y: 12.6))
            path.addCurve(to: CGPoint(x: 10, y: 14.5), control1: CGPoint(x: 9.3, y: 13.6), control2: CGPoint(x: 9.6, y: 14.1))
            path.addCurve(to: CGPoint(x: 11, y: 15.5), control1: CGPoint(x: 10.4, y: 14.9), control2: CGPoint(x: 10.7, y: 15.2))
            path.addLine(to: CGPoint(x: 11, y: 15.8))
            path.addLine(to: CGPoint(x: 10.7, y: 15.9))
            path.addLine(to: CGPoint(x: 10, y: 16))
            path.addCurve(to: CGPoint(x: 8, y: 16.2), control1: CGPoint(x: 9.5, y: 16.1), control2: CGPoint(x: 8.8, y: 16.2))
            path.addCurve(to: CGPoint(x: 4, y: 15.2), control1: CGPoint(x: 6.5, y: 16.2), control2: CGPoint(x: 5, y: 15.8))
            path.addCurve(to: CGPoint(x: 2, y: 12.5), control1: CGPoint(x: 3, y: 14.6), control2: CGPoint(x: 2.5, y: 13.6))
            path.addCurve(to: CGPoint(x: 2.2, y: 11.5), control1: CGPoint(x: 1.9, y: 12.1), control2: CGPoint(x: 2, y: 11.8))
            path.addCurve(to: CGPoint(x: 2.5, y: 11), control1: CGPoint(x: 2.3, y: 11.3), control2: CGPoint(x: 2.4, y: 11.1))
            path.addCurve(to: CGPoint(x: 3, y: 10.5), control1: CGPoint(x: 2.6, y: 10.9), control2: CGPoint(x: 2.8, y: 10.7))
            path.addCurve(to: CGPoint(x: 8, y: 7.5), control1: CGPoint(x: 4.5, y: 9), control2: CGPoint(x: 6.5, y: 8))
            path.addCurve(to: CGPoint(x: 12, y: 7.5), control1: CGPoint(x: 9.5, y: 8), control2: CGPoint(x: 11, y: 8))
            path.addCurve(to: CGPoint(x: 14, y: 8.5), control1: CGPoint(x: 12.8, y: 7.7), control2: CGPoint(x: 13.5, y: 8))
            path.addCurve(to: CGPoint(x: 15, y: 10), control1: CGPoint(x: 14.5, y: 9), control2: CGPoint(x: 14.8, y: 9.5))
            path.addCurve(to: CGPoint(x: 15, y: 12), control1: CGPoint(x: 15.2, y: 10.5), control2: CGPoint(x: 15.2, y: 11.5))
            path.addCurve(to: CGPoint(x: 14, y: 14), control1: CGPoint(x: 14.8, y: 12.8), control2: CGPoint(x: 14.5, y: 13.5))
            path.addCurve(to: CGPoint(x: 11, y: 15.5), control1: CGPoint(x: 13.2, y: 14.8), control2: CGPoint(x: 12.2, y: 15.3))
            path.addCurve(to: CGPoint(x: 8, y: 15.5), control1: CGPoint(x: 10, y: 15.2), control2: CGPoint(x: 9, y: 15.5))
        }
        .fill(Color.white)
        .frame(width: 24, height: 24)
    }
}

// MARK: - 微博图标
struct 微博Icon: View {
    var body: some View {
        Path { path in
            path.move(to: CGPoint(x: 12, y: 0))
            path.addCurve(to: CGPoint(x: 6, y: 0), control1: CGPoint(x: 9.5, y: 0), control2: CGPoint(x: 7.5, y: 0))
            path.addCurve(to: CGPoint(x: 0, y: 6), control1: CGPoint(x: 2.7, y: 0), control2: CGPoint(x: 0, y: 2.7))
            path.addCurve(to: CGPoint(x: 0, y: 12), control1: CGPoint(x: 0, y: 7.5), control2: CGPoint(x: 0, y: 9.5))
            path.addCurve(to: CGPoint(x: 6, y: 18), control1: CGPoint(x: 0, y: 15.3), control2: CGPoint(x: 2.7, y: 18))
            path.addCurve(to: CGPoint(x: 12, y: 18), control1: CGPoint(x: 7.5, y: 18), control2: CGPoint(x: 9.5, y: 18))
            path.addCurve(to: CGPoint(x: 18, y: 12), control1: CGPoint(x: 16.2, y: 18), control2: CGPoint(x: 18, y: 15.3))
            path.addCurve(to: CGPoint(x: 18, y: 6), control1: CGPoint(x: 18, y: 9.5), control2: CGPoint(x: 18, y: 7.5))
            path.addCurve(to: CGPoint(x: 12, y: 0), control1: CGPoint(x: 18, y: 2.7), control2: CGPoint(x: 16.2, y: 0))
            path.closeSubpath()

            // 中间白色部分
            path.move(to: CGPoint(x: 16.2, y: 14))
            path.addCurve(to: CGPoint(x: 14.5, y: 13.5), control1: CGPoint(x: 15.8, y: 13.8), control2: CGPoint(x: 15.2, y: 13.6))
            path.addCurve(to: CGPoint(x: 13, y: 13), control1: CGPoint(x: 14, y: 13.4), control2: CGPoint(x: 13.5, y: 13.2))
            path.addCurve(to: CGPoint(x: 12, y: 12.5), control1: CGPoint(x: 12.7, y: 12.9), control2: CGPoint(x: 12.3, y: 12.7))
            path.addCurve(to: CGPoint(x: 11, y: 11.8), control1: CGPoint(x: 11.7, y: 12.3), control2: CGPoint(x: 11.3, y: 12))
            path.addCurve(to: CGPoint(x: 10, y: 10.8), control1: CGPoint(x: 10.7, y: 11.6), control2: CGPoint(x: 10.3, y: 11.2))
            path.addCurve(to: CGPoint(x: 9.3, y: 9.6), control1: CGPoint(x: 9.7, y: 10.4), control2: CGPoint(x: 9.5, y: 10))
            path.addCurve(to: CGPoint(x: 9, y: 8.5), control1: CGPoint(x: 9.1, y: 9.2), control2: CGPoint(x: 9, y: 8.8))
            path.addCurve(to: CGPoint(x: 9.2, y: 7.5), control1: CGPoint(x: 9, y: 8), control2: CGPoint(x: 9.1, y: 7.7))
            path.addCurve(to: CGPoint(x: 10, y: 6.5), control1: CGPoint(x: 9.3, y: 7.3), control2: CGPoint(x: 9.6, y: 6.9))
            path.addCurve(to: CGPoint(x: 12, y: 5.5), control1: CGPoint(x: 10.7, y: 6), control2: CGPoint(x: 11.3, y: 5.7))
            path.addCurve(to: CGPoint(x: 14, y: 5.5), control1: CGPoint(x: 12.7, y: 5.7), control2: CGPoint(x: 13.3, y: 5.7))
            path.addCurve(to: CGPoint(x: 15.5, y: 6), control1: CGPoint(x: 14.7, y: 5.5), control2: CGPoint(x: 15.2, y: 5.7))
            path.addCurve(to: CGPoint(x: 16.5, y: 7), control1: CGPoint(x: 15.9, y: 6.3), control2: CGPoint(x: 16.3, y: 6.6))
            path.addCurve(to: CGPoint(x: 16.8, y: 8), control1: CGPoint(x: 16.7, y: 7.3), control2: CGPoint(x: 16.8, y: 7.6))
            path.addCurve(to: CGPoint(x: 16.5, y: 9), control1: CGPoint(x: 16.8, y: 8.3), control2: CGPoint(x: 16.7, y: 8.6))
            path.addCurve(to: CGPoint(x: 16, y: 10), control1: CGPoint(x: 16.3, y: 9.3), control2: CGPoint(x: 16.1, y: 9.6))
            path.addCurve(to: CGPoint(x: 15.2, y: 10.8), control1: CGPoint(x: 15.8, y: 10.3), control2: CGPoint(x: 15.5, y: 10.6))
            path.addCurve(to: CGPoint(x: 14.3, y: 11.4), control1: CGPoint(x: 15, y: 11), control2: CGPoint(x: 14.7, y: 11.2))
            path.addCurve(to: CGPoint(x: 13.3, y: 11.8), control1: CGPoint(x: 14, y: 11.6), control2: CGPoint(x: 13.7, y: 11.7))
            path.addCurve(to: CGPoint(x: 12.5, y: 12), control1: CGPoint(x: 13, y: 11.9), control2: CGPoint(x: 12.7, y: 12))
            path.addCurve(to: CGPoint(x: 12, y: 12), control1: CGPoint(x: 12.3, y: 12), control2: CGPoint(x: 12, y: 12))
            path.addCurve(to: CGPoint(x: 11.5, y: 12), control1: CGPoint(x: 11.8, y: 12), control2: CGPoint(x: 11.5, y: 12))
            path.addCurve(to: CGPoint(x: 10.5, y: 11.8), control1: CGPoint(x: 11.2, y: 12), control2: CGPoint(x: 10.8, y: 11.9))
            path.addCurve(to: CGPoint(x: 9.5, y: 11.4), control1: CGPoint(x: 10.2, y: 11.7), control2: CGPoint(x: 9.8, y: 11.6))
            path.addCurve(to: CGPoint(x: 8.8, y: 10.8), control1: CGPoint(x: 9.2, y: 11.2), control2: CGPoint(x: 9, y: 11))
            path.addCurve(to: CGPoint(x: 8.3, y: 10), control1: CGPoint(x: 8.5, y: 10.6), control2: CGPoint(x: 8.3, y: 10.3))
            path.addCurve(to: CGPoint(x: 8.2, y: 9.2), control1: CGPoint(x: 8.2, y: 9.8), control2: CGPoint(x: 8.2, y: 9.5))
            path.addCurve(to: CGPoint(x: 8.5, y: 8.3), control1: CGPoint(x: 8.2, y: 8.9), control2: CGPoint(x: 8.3, y: 8.6))
            path.addCurve(to: CGPoint(x: 9, y: 7.5), control1: CGPoint(x: 8.6, y: 8), control2: CGPoint(x: 8.8, y: 7.7))
            path.addCurve(to: CGPoint(x: 10, y: 6.5), control1: CGPoint(x: 9.3, y: 7.2), control2: CGPoint(x: 9.6, y: 6.8))
            path.addCurve(to: CGPoint(x: 12, y: 5.5), control1: CGPoint(x: 10.7, y: 6), control2: CGPoint(x: 11.3, y: 5.7))
        }
        .fill(.white)
        .frame(width: 24, height: 24)
    }
}

#Preview {
    Login03()
}

// MARK: - 弹性按钮样式
struct BouncyButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.5), value: configuration.isPressed)
    }
}
