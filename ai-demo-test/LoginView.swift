import SwiftUI

struct LoginView: View {
    @State private var merchantId: String = ""
    @State private var account: String = ""
    @State private var password: String = ""
    @State private var selectedHotel: String = ""
    @State private var rememberMe: Bool = false
    @State private var agreedToTerms: Bool = false
    @State private var showPassword: Bool = false
    @State private var showHotelPicker: Bool = false

    // MARK: - Colors
    private let primaryColor = Color(hex: "FF7F7F")
    private let primaryDarkColor = Color(hex: "E57373")
    private let backgroundMain = Color.white
    private let backgroundFooter = Color(hex: "E57373")
    private let inputFill = Color(hex: "F5F7FA")
    private let textDark = Color(hex: "333333")
    private let textGray = Color(hex: "999999")
    private let iconGray = Color(hex: "999999")

    // MARK: - Hotels
    private let hotels = ["请选择酒店", "北京希尔顿酒店", "上海外滩华尔道夫", "深圳四季酒店", "广州白天鹅宾馆"]

    var body: some View {
        ZStack {
            // 底部背景
            primaryDarkColor
                .frame(maxHeight: .infinity)
                .frame(maxHeight: 120)
                .frame(maxHeight: .infinity, alignment: .bottom)

            // 主卡片
            VStack(spacing: 0) {
                Spacer()

                // 顶部功能区 - 设置按钮
                HStack {
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 20))
                            .foregroundColor(textDark)
                            .frame(width: 44, height: 44)
                            .background(Color(hex: "F5F5F5"))
                            .clipShape(Circle())
                    }
                    .padding(.trailing, 20)
                    .padding(.top, 60)
                }

                Spacer()

                // 品牌标识区
                VStack(spacing: 12) {
                    // Logo
                    ZStack {
                        Circle()
                            .fill(primaryColor)
                            .frame(width: 80, height: 80)

                        Image(systemName: "building.2.fill")
                            .font(.system(size: 36))
                            .foregroundColor(.white)
                    }

                    Text("掌讯通")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(textDark)

                    Text("欢迎回来")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(textGray)
                }
                .padding(.bottom, 32)

                // 表单输入区
                VStack(spacing: 20) {
                    // 商户号
                    VStack(alignment: .leading, spacing: 8) {
                        Text("商户号ID")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(textDark)

                        HStack {
                            Image(systemName: "building.2")
                                .foregroundColor(iconGray)
                                .frame(width: 20)

                            TextField("请输入商户号ID", text: $merchantId)
                                .font(.system(size: 16))
                                .foregroundColor(textDark)
                        }
                        .padding()
                        .background(inputFill)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 32)

                    // 账号
                    VStack(alignment: .leading, spacing: 8) {
                        Text("账号或手机号")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(textDark)

                        HStack {
                            Image(systemName: "person.fill")
                                .foregroundColor(iconGray)
                                .frame(width: 20)

                            TextField("请输入账号或手机号", text: $account)
                                .font(.system(size: 16))
                                .foregroundColor(textDark)
                        }
                        .padding()
                        .background(inputFill)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 32)

                    // 密码
                    VStack(alignment: .leading, spacing: 8) {
                        Text("密码")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(textDark)

                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(iconGray)
                                .frame(width: 20)

                            if showPassword {
                                TextField("请输入密码", text: $password)
                                    .font(.system(size: 16))
                                    .foregroundColor(textDark)
                            } else {
                                SecureField("请输入密码", text: $password)
                                    .font(.system(size: 16))
                                    .foregroundColor(textDark)
                            }

                            Button(action: { showPassword.toggle() }) {
                                Image(systemName: showPassword ? "eye.fill" : "eye.slash.fill")
                                    .foregroundColor(iconGray)
                            }

                            Text("忘记密码?")
                                .font(.system(size: 14))
                                .foregroundColor(primaryColor)
                                .padding(.leading, 8)
                        }
                        .padding()
                        .background(inputFill)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 32)

                    // 酒店选择
                    VStack(alignment: .leading, spacing: 8) {
                        Text("请选择酒店")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(textDark)

                        Button(action: { showHotelPicker = true }) {
                            HStack {
                                Image(systemName: "building.2")
                                    .foregroundColor(iconGray)
                                    .frame(width: 20)

                                Text(selectedHotel.isEmpty ? "请选择酒店" : selectedHotel)
                                    .font(.system(size: 16))
                                    .foregroundColor(selectedHotel.isEmpty ? textGray : textDark)

                                Spacer()

                                Image(systemName: "chevron.down")
                                    .foregroundColor(iconGray)
                            }
                            .padding()
                            .background(inputFill)
                            .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal, 32)
                }
                .padding(.bottom, 24)

                // 操作与交互区
                VStack(spacing: 20) {
                    // 记住我
                    HStack {
                        Button(action: { rememberMe.toggle() }) {
                            HStack(spacing: 8) {
                                Image(systemName: rememberMe ? "checkmark.square.fill" : "square")
                                    .foregroundColor(rememberMe ? textDark : textGray)
                                    .font(.system(size: 18))

                                Text("记住我")
                                    .font(.system(size: 14))
                                    .foregroundColor(textDark)
                            }
                        }

                        Spacer()
                    }
                    .padding(.horizontal, 32)

                    // 登录按钮
                    Button(action: {}) {
                        Text("登录")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(
                                LinearGradient(
                                    colors: [primaryColor, primaryDarkColor],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(26)
                            .shadow(color: primaryColor.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.horizontal, 32)

                    // 协议勾选
                    HStack(spacing: 8) {
                        Button(action: { agreedToTerms.toggle() }) {
                            Image(systemName: agreedToTerms ? "checkmark.square.fill" : "square")
                                .foregroundColor(agreedToTerms ? textDark : textGray)
                                .font(.system(size: 16))
                        }

                        Text("我已阅读并同意")
                            .font(.system(size: 14))
                            .foregroundColor(textDark)

                        Text("《隐私协议》")
                            .font(.system(size: 14))
                            .foregroundColor(primaryColor)

                        Text("和")
                            .font(.system(size: 14))
                            .foregroundColor(textDark)

                        Text("《用户条款》")
                            .font(.system(size: 14))
                            .foregroundColor(primaryColor)
                    }
                    .padding(.horizontal, 32)
                }
                .padding(.bottom, 32)

                Spacer()
            }
            .background(
                backgroundMain
                    .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: 40, bottomTrailingRadius: 40))
            )
            .frame(maxHeight: .infinity)

            // 底部引导区
            VStack {
                Spacer()

                HStack(spacing: 8) {
                    Text("还没有账号？")
                        .font(.system(size: 14))
                        .foregroundColor(.white)

                    Text("立即注册")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .underline()
                }
                .padding(.bottom, 32)
            }
        }
        .sheet(isPresented: $showHotelPicker) {
            HotelPickerView(selectedHotel: $selectedHotel, hotels: hotels)
                .presentationDetents([.medium])
        }
        .ignoresSafeArea(.keyboard)
    }
}

// MARK: - Hotel Picker View
struct HotelPickerView: View {
    @Binding var selectedHotel: String
    let hotels: [String]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("选择酒店")
                    .font(.system(size: 18, weight: .semibold))
                Spacer()
                Button("取消") { dismiss() }
                    .foregroundColor(.gray)
            }
            .padding()

            Divider()

            List(hotels, id: \.self) { hotel in
                Button(action: {
                    selectedHotel = hotel
                    dismiss()
                }) {
                    HStack {
                        Text(hotel)
                            .foregroundColor(.primary)
                        Spacer()
                        if hotel == selectedHotel {
                            Image(systemName: "checkmark")
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Preview
struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
