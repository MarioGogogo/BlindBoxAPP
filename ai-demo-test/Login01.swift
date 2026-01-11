//
//  Login01.swift
//  ai-demo-test
//
//  Created by hero on 2026/1/11.
//

import SwiftUI

// MARK: - Color Extension
extension Color {
    static let primaryCoral = Color(hex: "FF7F7F")
    static let footerCoral = Color(hex: "E57373")
    static let inputFill = Color(hex: "F5F7FA")
    static let textDark = Color(hex: "333333")
    static let textGray = Color(hex: "999999")
    
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Login View
struct Login01: View {
    @State private var merchantID: String = ""
    @State private var account: String = ""
    @State private var password: String = ""
    @State private var selectedHotel: String = ""
    @State private var rememberMe: Bool = false
    @State private var agreeToTerms: Bool = false
    @State private var showPassword: Bool = false
    @State private var isHotelPickerPresented: Bool = false
    
    let hotels = ["七天酒店", "如家酒店", "汉庭酒店", "锦江之星", "格林豪泰"]
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 底部背景层 - 珊瑚粉色
                Color.footerCoral
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // 主卡片区域
                    mainCard(geometry: geometry)
                    
                    // 底部注册引导区
                    footerSection
                }
            }
        }
    }
    
    // MARK: - 主卡片
    private func mainCard(geometry: GeometryProxy) -> some View {
        VStack(spacing: 0) {
            // 顶部功能区
            topBar
            
            // 品牌标识区
            brandSection
                .padding(.top, 24)
            
            // 表单输入区
            formSection
                .padding(.top, 32)
            
            // 操作与交互区
            actionSection
                .padding(.top, 24)
            
            Spacer(minLength: 32)
        }
        .padding(.horizontal, 28)
        .frame(maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 0)
                .fill(Color.white)
                .clipShape(
                    CustomRoundedCorner(radius: 36, corners: [.bottomLeft, .bottomRight])
                )
        )
        .ignoresSafeArea(edges: .top)
    }
    
    // MARK: - 顶部功能区
    private var topBar: some View {
        HStack {
            Spacer()
            Button(action: {
                // 设置操作
            }) {
                ZStack {
                    Circle()
                        .fill(Color.inputFill)
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 18))
                        .foregroundColor(Color.textGray)
                }
            }
        }
        .padding(.top, 56)
    }
    
    // MARK: - 品牌标识区
    private var brandSection: some View {
        VStack(spacing: 12) {
            // Logo
            ZStack {
                Circle()
                    .fill(Color.primaryCoral)
                    .frame(width: 72, height: 72)
                
                Image(systemName: "building.2.fill")
                    .font(.system(size: 32))
                    .foregroundColor(.white)
            }
            
            // 主标题
            Text("掌讯通")
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(Color.textDark)
            
            // 副标题
            Text("欢迎回来")
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(Color.textGray)
        }
    }
    
    // MARK: - 表单输入区
    private var formSection: some View {
        VStack(spacing: 20) {
            // 商户号ID
            InputField(
                label: "商户号ID",
                placeholder: "请输入商户号ID",
                text: $merchantID,
                leadingIcon: "storefront.fill"
            )
            
            // 账号或手机号
            InputField(
                label: "账号或手机号",
                placeholder: "请输入账号或手机号",
                text: $account,
                leadingIcon: "person.fill"
            )
            
            // 密码
            VStack(alignment: .leading, spacing: 8) {
                Text("密码")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color.textDark)
                
                HStack(spacing: 12) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 16))
                        .foregroundColor(Color.textGray)
                        .frame(width: 20)
                    
                    Group {
                        if showPassword {
                            TextField("请输入密码", text: $password)
                        } else {
                            SecureField("请输入密码", text: $password)
                        }
                    }
                    .font(.system(size: 15))
                    .foregroundColor(Color.textDark)
                    
                    Button(action: {
                        showPassword.toggle()
                    }) {
                        Image(systemName: showPassword ? "eye.fill" : "eye.slash.fill")
                            .font(.system(size: 16))
                            .foregroundColor(Color.textGray)
                    }
                    
                    Button(action: {
                        // 忘记密码
                    }) {
                        Text("忘记密码?")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(Color.primaryCoral)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.inputFill)
                )
            }
            
            // 请选择酒店
            VStack(alignment: .leading, spacing: 8) {
                Text("请选择酒店")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color.textDark)
                
                Button(action: {
                    isHotelPickerPresented = true
                }) {
                    HStack(spacing: 12) {
                        Image(systemName: "building.fill")
                            .font(.system(size: 16))
                            .foregroundColor(Color.textGray)
                            .frame(width: 20)
                        
                        Text(selectedHotel.isEmpty ? "请选择酒店" : selectedHotel)
                            .font(.system(size: 15))
                            .foregroundColor(selectedHotel.isEmpty ? Color.textGray : Color.textDark)
                        
                        Spacer()
                        
                        Image(systemName: "chevron.down")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color.textGray)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.inputFill)
                    )
                }
                .actionSheet(isPresented: $isHotelPickerPresented) {
                    ActionSheet(
                        title: Text("请选择酒店"),
                        buttons: hotels.map { hotel in
                            .default(Text(hotel)) {
                                selectedHotel = hotel
                            }
                        } + [.cancel(Text("取消"))]
                    )
                }
            }
        }
    }
    
    // MARK: - 操作与交互区
    private var actionSection: some View {
        VStack(spacing: 16) {
            // 记住我
            HStack {
                Button(action: {
                    rememberMe.toggle()
                }) {
                    HStack(spacing: 8) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(rememberMe ? Color.textDark : Color.clear)
                                .frame(width: 18, height: 18)
                            
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(rememberMe ? Color.textDark : Color.textGray, lineWidth: 1.5)
                                .frame(width: 18, height: 18)
                            
                            if rememberMe {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white)
                            }
                        }
                        
                        Text("记住我")
                            .font(.system(size: 14))
                            .foregroundColor(Color.textDark)
                    }
                }
                
                Spacer()
            }
            .padding(.top, 8)
            
            // 登录按钮
            Button(action: {
                // 登录操作
            }) {
                Text("登录")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.primaryCoral)
                            .shadow(color: Color.primaryCoral.opacity(0.4), radius: 12, x: 0, y: 6)
                    )
            }
            .padding(.top, 16)
            
            // 协议勾选
            HStack(alignment: .top, spacing: 8) {
                Button(action: {
                    agreeToTerms.toggle()
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(agreeToTerms ? Color.textDark : Color.clear)
                            .frame(width: 18, height: 18)
                        
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(agreeToTerms ? Color.textDark : Color.textGray, lineWidth: 1.5)
                            .frame(width: 18, height: 18)
                        
                        if agreeToTerms {
                            Image(systemName: "checkmark")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
                
                HStack(spacing: 0) {
                    Text("我已阅读并同意")
                        .font(.system(size: 13))
                        .foregroundColor(Color.textDark)
                    
                    Button(action: {
                        // 隐私协议
                    }) {
                        Text("《隐私协议》")
                            .font(.system(size: 13))
                            .foregroundColor(Color.primaryCoral)
                    }
                    
                    Text("和")
                        .font(.system(size: 13))
                        .foregroundColor(Color.textDark)
                    
                    Button(action: {
                        // 用户条款
                    }) {
                        Text("《用户条款》")
                            .font(.system(size: 13))
                            .foregroundColor(Color.primaryCoral)
                    }
                }
            }
            .padding(.top, 8)
        }
    }
    
    // MARK: - 底部引导区
    private var footerSection: some View {
        HStack(spacing: 4) {
            Text("还没有账号？")
                .font(.system(size: 15))
                .foregroundColor(.white)
            
            Button(action: {
                // 注册操作
            }) {
                Text("立即注册")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white)
                    .underline()
            }
        }
        .frame(height: 72)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - 简单输入框组件
struct InputField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    let leadingIcon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color.textDark)
            
            HStack(spacing: 12) {
                Image(systemName: leadingIcon)
                    .font(.system(size: 16))
                    .foregroundColor(Color.textGray)
                    .frame(width: 20)
                
                TextField(placeholder, text: $text)
                    .font(.system(size: 15))
                    .foregroundColor(Color.textDark)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.inputFill)
            )
        }
    }
}

// MARK: - 自定义圆角形状
struct CustomRoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

// MARK: - Preview
#Preview {
    Login01()
}
