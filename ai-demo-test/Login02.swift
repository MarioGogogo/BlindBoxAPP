//
//  Login02.swift
//  ai-demo-test
//
//  Created by hero on 2026/1/11.
//

import SwiftUI

struct Login02: View {
    // 状态变量
    @State private var merchantId: String = ""
    @State private var account: String = ""
    @State private var password: String = ""
    @State private var selectedHotel: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var rememberMe: Bool = false
    @State private var agreeToTerms: Bool = false
    @State private var showHotelPicker: Bool = false

    // 酒店选项
    private let hotelOptions = ["请选择酒店", "希尔顿酒店", "万豪酒店", "洲际酒店", "香格里拉酒店"]

    // 主题颜色
    private let primaryColor = Color(red: 1.0, green: 0.5, blue: 0.5)
    private let footerColor = Color(red: 0.9, green: 0.45, blue: 0.45)
    private let inputBackgroundColor = Color(red: 0.96, green: 0.97, blue: 0.98)

    var body: some View {
        ZStack {
            // 主背景色
            footerColor
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // 白色卡片区域
                VStack(spacing: 0) {
                    // 顶部功能区 - 设置按钮
                    HStack {
                        Spacer()
                        Button(action: {
                            // 设置按钮点击事件
                        }) {
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: 18))
                                .foregroundColor(.gray)
                                .frame(width: 40, height: 40)
                                .background(Color.gray.opacity(0.15))
                                .clipShape(Circle())
                        }
                        .padding(.top, 20)
                        .padding(.trailing, 24)
                    }

                    // 品牌标识区
                    VStack(spacing: 12) {
                        // Logo
                        ZStack {
                            Circle()
                                .fill(primaryColor)
                                .frame(width: 80, height: 80)

                            Image(systemName: "building.columns.fill")
                                .font(.system(size: 36))
                                .foregroundColor(.white)
                        }

                        Text("掌讯通")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))

                        Text("欢迎回来")
                            .font(.system(size: 16))
                            .foregroundColor(Color.gray)
                    }
                    .padding(.top, 20)
                    .padding(.bottom, 40)

                    // 表单区域
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {
                            // 商户号输入
                            inputField(
                                label: "商户号ID",
                                placeholder: "请输入商户号ID",
                                icon: "building.2.fill",
                                text: $merchantId
                            )

                            // 账号输入
                            inputField(
                                label: "账号或手机号",
                                placeholder: "请输入账号或手机号",
                                icon: "person.fill",
                                text: $account
                            )

                            // 密码输入
                            passwordField()

                            // 酒店选择
                            hotelSelectionField()

                            // 记住我
                            HStack {
                                CheckboxView(isChecked: $rememberMe)
                                Text("记住我")
                                    .font(.system(size: 15))
                                    .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))
                                Spacer()
                            }

                            // 登录按钮
                            Button(action: {
                                // 登录逻辑
                            }) {
                                Text("登录")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 54)
                                    .background(
                                        LinearGradient(
                                            gradient: Gradient(colors: [primaryColor, primaryColor.opacity(0.8)]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .clipShape(RoundedRectangle(cornerRadius: 27))
                                    .shadow(color: primaryColor.opacity(0.4), radius: 8, x: 0, y: 4)
                            }
                            .padding(.top, 32)

                            // 协议勾选
                            HStack(alignment: .top, spacing: 8) {
                                CheckboxView(isChecked: $agreeToTerms)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("我已阅读并同意")
                                        .font(.system(size: 13))
                                        .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))

                                    HStack(spacing: 4) {
                                        Link(destination: URL(string: "#")!) {
                                            Text("《隐私协议》")
                                                .font(.system(size: 13))
                                                .foregroundColor(primaryColor)
                                        }

                                        Text("和")
                                            .font(.system(size: 13))
                                            .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))

                                        Link(destination: URL(string: "#")!) {
                                            Text("《用户条款》")
                                                .font(.system(size: 13))
                                                .foregroundColor(primaryColor)
                                        }
                                    }
                                }
                            }
                            .padding(.top, 16)
                        }
                        .padding(.horizontal, 28)
                    }
                }
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 40)
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: -5)
                )
                .clipShape(RoundedRectangle(cornerRadius: 40))

                // 底部引导区
                HStack(spacing: 6) {
                    Text("还没有账号？")
                        .font(.system(size: 15))
                        .foregroundColor(.white)

                    Button(action: {
                        // 注册逻辑
                    }) {
                        Text("立即注册")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.white)
                            .underline()
                    }
                }
                .padding(.top, 30)
                .padding(.bottom, 20)
            }
        }
        .overlay {
            if showHotelPicker {
               酒店选择器()
            }
        }
    }

    // 通用输入框组件
    @ViewBuilder
    private func inputField(label: String, placeholder: String, icon: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.33, green: 0.33, blue: 0.33))

            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(Color.gray)
                    .frame(width: 24)

                TextField(placeholder, text: text)
                    .font(.system(size: 15))

                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(inputBackgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    // 密码输入框
    @ViewBuilder
    private func passwordField() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("密码")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.33, green: 0.33, blue: 0.33))

            HStack(spacing: 12) {
                Image(systemName: "lock.fill")
                    .font(.system(size: 18))
                    .foregroundColor(Color.gray)
                    .frame(width: 24)

                Group {
                    if isPasswordVisible {
                        TextField("请输入密码", text: $password)
                    } else {
                        SecureField("请输入密码", text: $password)
                    }
                }
                .font(.system(size: 15))

                Spacer()

                // 眼睛图标
                Button(action: {
                    isPasswordVisible.toggle()
                }) {
                    Image(systemName: isPasswordVisible ? "eye.fill" : "eye.slash.fill")
                        .font(.system(size: 16))
                        .foregroundColor(Color.gray)
                }

                // 忘记密码链接
                Link(destination: URL(string: "#")!) {
                    Text("忘记密码?")
                        .font(.system(size: 13))
                        .foregroundColor(primaryColor)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(inputBackgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    // 酒店选择框
    @ViewBuilder
    private func hotelSelectionField() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("请选择酒店")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.33, green: 0.33, blue: 0.33))

            Button(action: {
                withAnimation {
                    showHotelPicker.toggle()
                }
            }) {
                HStack(spacing: 12) {
                    Image(systemName: "building.fill")
                        .font(.system(size: 18))
                        .foregroundColor(Color.gray)
                        .frame(width: 24)

                    Text(selectedHotel.isEmpty ? "请选择酒店" : selectedHotel)
                        .font(.system(size: 15))
                        .foregroundColor(selectedHotel.isEmpty ? .gray : Color(red: 0.2, green: 0.2, blue: 0.2))

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color.gray)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(inputBackgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(PlainButtonStyle())
        }
    }

    // 酒店选择器弹窗
    @ViewBuilder
    private func 酒店选择器() -> some View {
        ZStack {
            // 半透明背景
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation {
                        showHotelPicker = false
                    }
                }

            // 选择器面板
            VStack(spacing: 0) {
                Text("选择酒店")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))
                    .frame(maxWidth: .infinity)
                    .padding(.top, 20)
                    .padding(.bottom, 16)

                Divider()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        ForEach(hotelOptions, id: \.self) { hotel in
                            Button(action: {
                                selectedHotel = hotel
                                withAnimation {
                                    showHotelPicker = false
                                }
                            }) {
                                HStack {
                                    Text(hotel)
                                        .font(.system(size: 16))
                                        .foregroundColor(selectedHotel == hotel ? primaryColor : Color(red: 0.2, green: 0.2, blue: 0.2))
                                    Spacer()
                                    if selectedHotel == hotel {
                                        Image(systemName: "checkmark")
                                            .foregroundColor(primaryColor)
                                    }
                                }
                                .padding(.horizontal, 24)
                                .padding(.vertical, 16)
                                .background(selectedHotel == hotel ? primaryColor.opacity(0.1) : Color.clear)
                            }
                            .buttonStyle(PlainButtonStyle())

                            if hotel != hotelOptions.last {
                                Divider()
                                    .padding(.leading, 24)
                            }
                        }
                    }
                }
                .frame(maxHeight: 300)
            }
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
            )
            .padding(.horizontal, 40)
        }
    }
}

// 自定义复选框视图
struct CheckboxView: View {
    @Binding var isChecked: Bool

    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
                isChecked.toggle()
            }
        }) {
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(isChecked ? Color(red: 0.2, green: 0.2, blue: 0.2) : Color.gray.opacity(0.3))
                    .frame(width: 22, height: 22)

                if isChecked {
                    Image(systemName: "checkmark")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.white)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    Login02()
}
