//
//  ProfileCenter.swift
//  ai-demo-test
//
//  Created by hero on 2026/1/11.
//

import SwiftUI

struct ProfileCenter: View {
    var onLogout: () -> Void = {}

    var body: some View {
        ZStack {
            Color(red: 0.07, green: 0.03, blue: 0.05)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Navigation Bar
                    navBar

                    // Profile Header Section
                    profileHeaderSection

                    // My Orders Section
                    myOrdersSection

                    // My Blind Box Wall
                    blindBoxWallSection

                    // Menu List
                    menuListSection

                    // Exit Button
                    exitButtonSection
                }
            }
        }
    }

    // MARK: - 顶部导航栏
    var navBar: some View {
        HStack {
            // 左侧设置按钮
            Button(action: {}) {
                Image(systemName: "gearshape.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.white)
                    .frame(width: 48, height: 48)
            }

            Spacer()

            // 中间标题
            Text("个人中心")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)

            Spacer()

            // 右侧分享按钮
            Button(action: {}) {
                Image(systemName: "square.and.arrow.up")
                    .font(.system(size: 24))
                    .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
                    .frame(width: 48, height: 48)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
        .background(
            Color(red: 0.07, green: 0.03, blue: 0.05).opacity(0.8)
                .background(.ultraThinMaterial)
        )
    }

    // MARK: - 个人资料头部区域
    var profileHeaderSection: some View {
        ZStack {
            // 网格渐变背景
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.15),
                    Color.clear,
                    Color(red: 0, green: 1, blue: 0.94).opacity(0.1)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 350)

            VStack(spacing: 0) {
                Spacer()
                    .frame(height: 24)

                // 头像区域
                ZStack {
                    // 霓虹发光边框
                    Circle()
                        .stroke(
                            Color(red: 0.96, green: 0.15, blue: 0.55),
                            lineWidth: 2
                        )
                        .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.5), radius: 10)
                        .frame(width: 136, height: 136)

                    Circle()
                        .fill(Color(red: 0.07, green: 0.03, blue: 0.05))
                        .frame(width: 128, height: 128)

                    AsyncImage(url: URL(string: "https://lh3.googleusercontent.com/aida-public/AB6AXuDSnYa_k20zCTligC98sBr_WuZvYRBhqVuZDpmbdXcykdM85QoMN1Ewe7re1GuToG5rC9tjfne0YWX1RGbCWRHQPvYHWdCm4sWpRNDOXjMr_7ZurmK_NL2Ty8mfdw5lfcsGvmDuKG9hkAq28Y8PaopXyKWkoudXwP4zD0uIEAH7sHKFAzbGL5er2l-HU96Br2azx_ekWltgfxr8npVrZbNtP53S_PQLSKmrgTRHkhROt46tZYaka9uewX0dw60c7q5oHzg7U6V4L8w")) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        case .failure, .empty:
                            Circle()
                                .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                        @unknown default:
                            Circle()
                                .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                        }
                    }
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(Color(red: 0.07, green: 0.03, blue: 0.05), lineWidth: 4)
                    )

                    // 认证徽章
                    Circle()
                        .fill(Color(red: 0.96, green: 0.15, blue: 0.55))
                        .frame(width: 32, height: 32)
                        .overlay(
                            Circle()
                                .stroke(Color(red: 0.07, green: 0.03, blue: 0.05), lineWidth: 2)
                        )
                        .overlay(
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 14))
                                .foregroundColor(.white)
                        )
                        .offset(x: 48, y: 48)
                }

                // 用户信息
                VStack(spacing: 4) {
                    Text("潮玩先锋_001")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)

                    HStack(spacing: 8) {
                        Text("PRO MEMBER")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                Capsule()
                                    .fill(Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.2))
                            )

                        Text("盲盒收藏家 | 潮流合伙人")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.7))
                    }
                }
                .padding(.top, 16)

                // 统计数据栏
                HStack(spacing: 12) {
                    // 收藏
                    VStack(spacing: 4) {
                        Text("128")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))

                        Text("收藏")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                            .uppercaseLetter()
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white.opacity(0.05))
                            .background(.ultraThinMaterial)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                            )
                    )

                    // 关注
                    VStack(spacing: 4) {
                        Text("256")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(.white)

                        Text("关注")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                            .uppercaseLetter()
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white.opacity(0.05))
                            .background(.ultraThinMaterial)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                            )
                    )

                    // 动态
                    VStack(spacing: 4) {
                        Text("12")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(.white)

                        Text("动态")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                            .uppercaseLetter()
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white.opacity(0.05))
                            .background(.ultraThinMaterial)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                            )
                    )
                }
                .padding(.horizontal, 16)
                .padding(.top, 32)

                // 编辑资料按钮
                Button(action: {}) {
                    Text("编辑资料")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                        .frame(minWidth: 140)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 12)
                        .background(
                            Capsule()
                                .fill(Color(red: 0.96, green: 0.15, blue: 0.55))
                                .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.3), radius: 12, y: 4)
                        )
                }
                .padding(.top, 24)

                Spacer()
                    .frame(height: 24)
            }
        }
    }

    // MARK: - 我的订单区域
    var myOrdersSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // 标题栏
            HStack {
                Text("我的订单")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)

                Spacer()

                Text("查看全部 ›")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
            }
            .padding(.horizontal, 16)
            .padding(.top, 40)

            // 订单状态图标
            HStack(spacing: 0) {
                OrderStatusItem(icon: "creditcard", label: "待付款")
                OrderStatusItem(icon: "cube.box", label: "待发货")
                OrderStatusItem(icon: "truck.box", label: "待收货")
                OrderStatusItem(icon: "bubble.left.fill", label: "待评价")
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 24)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.13, green: 0.06, blue: 0.1).opacity(0.4))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color.white.opacity(0.05), lineWidth: 1)
                    )
            )
            .padding(.horizontal, 16)
        }
    }

    // MARK: - 我的盲盒墙区域
    var blindBoxWallSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("我的盲盒墙")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 16)
                .padding(.top, 40)

            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 16),
                GridItem(.flexible(), spacing: 16)
            ], spacing: 16) {
                BlindBoxCard(
                    imageURL: "https://lh3.googleusercontent.com/aida-public/AB6AXuCmufVS_x9O-oGuhIlM9lNsP1kv_NWLBZGPjfTIKBY54HbLnK4fqysjxeKx_9xep6pvgA4j94qN4EYb6nb3QRfTCMOAoZWz7oRrPbVC4DhHt4Vykf5L7ExRUl6oJY5W8HQzrE0sxpDhtYkxml0zZUn6fO3Ht1opH3mxmoxrglEtRwrl2rUYT6c3IzENSX48adbNnjVRbSb2OaapQsa0fJzn0xTHcaLIXAumTZ1lhvQ7fxdwYxTPWiYwsneElVq6byqQfY_kAYE_1_U",
                    name: "SKULLPANDA",
                    series: "Mythology Edition"
                )

                BlindBoxCard(
                    imageURL: "https://lh3.googleusercontent.com/aida-public/AB6AXuASVjSQljpdPyuTA0giz6QlX6CBmRl5MHQjen78MozalIdKz2tPUJxzJiWNVO2K6qkIp00Qt_iGBrTaeZVCXQVwgdTVG07waDVjokxNeRiEPuBdXF2AX6nvkSdAr6zyc7r_tt0XMETwdBvjB_DKCj6YS4RA_gB-ZSskEzzIi7rjHhO3Ec5GfSq739i0kiPD9CvAe1oNzlXQrZNNP0e7GxUqwlQLa_VJe2DDNkpPVwesW_HfJwDkrIXRi-1uVGQWN0oqcPWyMPpYIq0",
                    name: "DIMOO",
                    series: "Galaxy Series"
                )

                BlindBoxCard(
                    imageURL: "https://lh3.googleusercontent.com/aida-public/AB6AXuCPQkl1B7f61hu6fVsG5MPsF3sqqeAab_hCjxOsiJHX_wkqsIodjuX5d6s5DZFZSsWSdmQ8PGsLGxmW5yDH1vSY6AdCOyTQuQwXGC8x5R-hGofwZLM9QpNa1lsR4r4daAxaYhVwYoHYp9jUidBXPl_OW4WMS20ReqhMgdngMAO8sZ1-c2sFBiQnOcL7Pi3u1bYx6PuO_tZ0Dib8JNCWOik7FgpJ1htnIIdge7sKQDuVjpL1rsyQBtTt6dZHLY4DKf1aQP5O9wdymzs",
                    name: "MOLLY",
                    series: "Cyber Street"
                )

                BlindBoxCard(
                    imageURL: "https://lh3.googleusercontent.com/aida-public/AB6AXuD-Ncaj3G8PEpKKayytPYsRijwqjdSf8pQytBkn9Q1tNYAxJR2ofuxj-vc9-WrEq6LCTpMFOfYlabIWnCHU879cE69Wpy-eeBeVzCm0Mywk3g4zucOxIjcNbvehV51GOXti-37zGTH3Z6bvS5DKbiBw38yhuiYcap9LFBdbDTqR1RtrxKgVM_BkQ8WlQ6t476kryN0Pdd40CSS1njsP_m92G_I3DsliwhexGtdRc6QevzSseIxukFA5DtGGSytpCuug7dHZ7fDRQ5M",
                    name: "LABUBU",
                    series: "Forest Party"
                )
            }
            .padding(.horizontal, 16)
        }
    }

    // MARK: - 菜单列表区域
    var menuListSection: some View {
        VStack(spacing: 8) {
            MenuListItem(icon: "person.fill", title: "账号设置")
            MenuListItem(icon: "location.fill", title: "收货地址")
            MenuListItem(icon: "questionmark.circle.fill", title: "帮助中心")
            MenuListItem(icon: "info.circle.fill", title: "关于我们")
        }
        .padding(.horizontal, 16)
        .padding(.top, 40)
    }

    // MARK: - 退出登录按钮
    var exitButtonSection: some View {
        Button(action: {
            onLogout()
        }) {
            ZStack {
                // 外层发光效果
                Capsule()
                    .stroke(Color(red: 0.96, green: 0.15, blue: 0.55), lineWidth: 2)
                    .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.6), radius: 4)
                    .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.4), radius: 10)
                    .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.3), radius: 20)
                    .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.2), radius: 30)

                // 内层发光边框
                Capsule()
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color(red: 0.96, green: 0.15, blue: 0.55),
                                Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.6),
                                Color(red: 0.96, green: 0.15, blue: 0.55)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        lineWidth: 2
                    )

                Text("退出登录")
                    .font(.system(size: 14, weight: .black))
                    .uppercaseLetter()
                    .tracking(4)
                    .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
            }
            .frame(height: 50)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
        }
        .padding(.horizontal, 16)
        .padding(.top, 32)
        .padding(.bottom, 120)
    }
}

// MARK: - 订单状态项组件
struct OrderStatusItem: View {
    let icon: String
    let label: String

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.1))
                    .frame(width: 48, height: 48)

                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
            }

            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - 盲盒卡片组件
struct BlindBoxCard: View {
    let imageURL: String
    let name: String
    let series: String

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(red: 0.13, green: 0.06, blue: 0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                )

            VStack(spacing: 0) {
                // 图片区域
                AsyncImage(url: URL(string: imageURL)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    case .failure, .empty:
                        Rectangle()
                            .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                    @unknown default:
                        Rectangle()
                            .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                    }
                }
                .frame(height: 200)
                .clipped()

                // 渐变遮罩
                LinearGradient(
                    colors: [
                        .clear,
                        Color.black.opacity(0.8)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 80)
                .offset(y: -40)

                // 文字信息
                VStack(alignment: .leading, spacing: 4) {
                    Text(name)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)

                    Text(series.uppercased())
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
            }
        }
        .aspectRatio(0.8, contentMode: .fit)
    }
}

// MARK: - 菜单列表项组件
struct MenuListItem: View {
    let icon: String
    let title: String

    var body: some View {
        Button(action: {}) {
            HStack(spacing: 16) {
                ZStack {
                    Image(systemName: icon)
                        .font(.system(size: 24))
                        .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
                }

                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 20))
                    .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(red: 0.13, green: 0.06, blue: 0.1).opacity(0.3))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color.white.opacity(0.05), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - 扩展方法
extension View {
    func uppercaseLetter() -> some View {
        self
    }
}

#Preview {
    ProfileCenter()
}
