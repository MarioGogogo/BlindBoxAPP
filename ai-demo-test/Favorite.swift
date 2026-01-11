//
//  Favorite.swift
//  ai-demo-test
//
//  Created by hero on 2026/1/11.
//

import SwiftUI

struct Favorite: View {
    @State private var selectedTab: ViewTab = .favorites
    @State private var showNotificationBadge = true

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.04, blue: 0.04)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Navigation Bar
                navBar

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 32) {
                        // Tab Switcher
                        tabSwitcher

                        // Trading Section
                        tradingSection

                        // Match Card
                        matchCard

                        // Nearby Players Section
                        nearbyPlayersSection
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 128)
                }
            }
        }
    }

    // MARK: - 顶部导航栏
    var navBar: some View {
        VStack(spacing: 0) {
            // 状态栏背景占位
            Color.clear
                .frame(height: 0)

            HStack {
                // 左侧占位（40pt）
                Color.clear
                    .frame(width: 40)

                Spacer()

                // 中间标题
                Text("玩家交易中心")
                    .font(.system(size: 24, weight: .black))
                    .italic()
                    .foregroundColor(.white)
                    .tracking(-1)

                Spacer()

                // 右侧通知按钮（40pt）
                Button(action: {}) {
                    ZStack(alignment: .topTrailing) {
                        Image(systemName: "bell.fill")
                            .font(.system(size: 28, weight: .medium))
                            .foregroundColor(.white)

                        // 未读徽章
                        if showNotificationBadge {
                            Circle()
                                .fill(Color(red: 0.96, green: 0.15, blue: 0.55))
                                .frame(width: 12, height: 12)
                                .overlay(
                                    Circle()
                                        .stroke(Color(red: 0.04, green: 0.04, blue: 0.04), lineWidth: 2)
                                )
                                .offset(x: 2, y: -2)
                        }
                    }
                    .frame(width: 40, height: 40)
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 64)
        }
        .background(
            Color(red: 0.04, green: 0.04, blue: 0.04).opacity(0.9)
                .background(.ultraThinMaterial)
                .ignoresSafeArea(edges: .top)
        )
        .overlay(alignment: .bottom) {
            // 底部4px白色边框
            Rectangle()
                .fill(Color.white)
                .frame(height: 4)
        }
    }

    var tabSwitcher: some View {
        HStack(spacing: 0) {
            ForEach([ViewTab.favorites, ViewTab.wishlist], id: \.self) { tab in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedTab = tab
                    }
                } label: {
                    Text(tab == .favorites ? "我的收藏" : "心愿单")
                        .font(.system(size: 12, weight: .black))
                        .tracking(2)
                        .foregroundColor(selectedTab == tab ? .white : Color.white.opacity(0.5))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            ZStack {
                                if selectedTab == tab {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color(red: 0.96, green: 0.15, blue: 0.55))
                                        .matchedGeometryEffect(id: "tabIndicator", in: tabAnimation)
                                }
                            }
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(4)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 0.09, green: 0.09, blue: 0.09))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.2), lineWidth: 2)
                )
        )
    }
    
    @Namespace private var tabAnimation

    var tradingSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                HStack(spacing: 4) {
                    Rectangle()
                        .fill(Color(red: 0.96, green: 0.15, blue: 0.55))
                        .frame(width: 4)

                    Text("正在交换")
                        .font(.system(size: 18, weight: .black))
                        .italic()
                        .foregroundColor(.white)
                }

                Spacer()

                HStack(spacing: 4) {
                    Text("12 件宝贝")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(Color(red: 0.96, green: 0.15, blue: 0.55))
                                .overlay(
                                    Capsule()
                                        .stroke(Color.white, lineWidth: 2)
                                )
                        )
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    TradingCard(
                        url: "https://lh3.googleusercontent.com/aida-public/AB6AXuCjaHmck_UsbDdQKFXdhlE9TXKufLCkq0LxZvLEAIfYHoYn3Je1paKiAocu0ON-KRk3VNs1LAWzW6WthkOBkyutOBM_LAb2-dUVkIHMqL-FpRviTMo61wQXtiL3YQR8ZeQ0UXgyP5bpUbX3fiuj_b61zu7HxJecw4z_oph9dOttDUJWp3rgGyrNs8x4GMU0fn7QRWNe9GZr-f8y9OVJEaVYUrJt54ZhhIbtm7PrkW0ZU8MoyEPq0Kn-9Ih2Ry8jhL0JPBpD4h1nPwo",
                        name: "赛博朋克 V1",
                        series: "霓虹之夜"
                    )

                    TradingCard(
                        url: "https://lh3.googleusercontent.com/aida-public/AB6AXuDjvpvrPsRuRGmBOugV2uVNpebS7AN59IjzjCSZEwPPJ6j3e-MIDXJKH9Ubw3t2thKd3KLoG3-ESBpAzJEKyIpwXMiTlCCk09VFVzxnN_j7H3j1nof2UyzrfX5h1lUFpFR4uygW8gn8p4B9R8b6gpUa4lAQWoa_xh16v3ELQ8IkRItywOKtrZxOm_zBPPJ3eAwrSvF4K3EFBA94sg1mMBPR2cpwWSh2pWPEVfAwl47XZzWKtBNFg9C2K0s6OPvqAvvVb2cTwv272-I",
                        name: "治愈系伙伴",
                        series: "棉花糖"
                    )

                    TradingCard(
                        url: "https://lh3.googleusercontent.com/aida-public/AB6AXuCQy079Lmc-n7vxvpHVQn8XRLsKPNs6gMyMpUtojn1WFmWioegvl8BkLF7jINH8FT6ypSSz32WGmcnHmX01MfwYdt6ZqMOez9KbHKQ1zGUw-7wN-qD3oItoh9u0Im7CpzGnrQmvwS2cGFhbyiMOd7hZaFTkg-oUtpy4wTF6buukeGxGFUe7Y1sEcB-K3nGlSDlveYMtIwiu7lGBMg-ET16_tZWXSPnCm_ZiG_tmDcbnpcFAY92jOjyXllGNJyfBikc_iq6sDAFM7uA",
                        name: "星际男孩",
                        series: "轨道计划"
                    )
                }
                .padding(.vertical, 4)
            }
        }
    }

    var matchCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(red: 0.96, green: 0.15, blue: 0.55))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.white, lineWidth: 4)
                )
                .shadow(color: Color(red: 0, green: 0.94, blue: 1), radius: 0, x: 8, y: 8)
                .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55).opacity(0.4), radius: 20)

            // Background icons
            VStack {
                HStack {
                    Spacer()
                    Image(systemName: "sparkles")
                        .font(.system(size: 120))
                        .foregroundColor(.white.opacity(0.3))
                        .rotationEffect(.degrees(12))
                        .offset(x: 30, y: -20)
                }

                Spacer()

                HStack {
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.white.opacity(0.2))
                        .rotationEffect(.degrees(-12))
                        .offset(x: -20, y: 10)
                    Spacer()
                }
            }
            .allowsHitTesting(false)

            VStack(spacing: 16) {
                // Match Badge
                Text("匹配成功!")
                    .font(.system(size: 12, weight: .black))
                    .italic()
                    .foregroundColor(.black)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(red: 1, green: 0.92, blue: 0.23))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.black, lineWidth: 2)
                            )
                            .shadow(color: .black, radius: 0, x: 2, y: 2)
                    )

                // Title
                Text("发现附近交易者!")
                    .font(.system(size: 32, weight: .black))
                    .italic()
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                // Trader Info
                HStack(spacing: 16) {
                    ZStack(alignment: .bottomTrailing) {
                        AsyncImage(url: URL(string: "https://lh3.googleusercontent.com/aida-public/AB6AXuAxPfe-t9Ulksfiv3KFNrv4hfTNdkCE9y6zqkjkmySm-c7kzuGRW_zrxqf7kyTy3ZEsMKmuZntrUU11vYs6jlWxfFa0lFHg5mI27Cg0cX-n6l-2Kf3IpaBWJKyaxu86lhbOHOK8ZFcagbgL9J4qZ_QKxUyptGXbeIWHCv4k9uCKQYzf8UO2nEH1iyVIcd-T_xL0qeeuaYMu5tnhAPo1eSYtq8IZWEIJXyKGlLg1Cm5qBcyqi-0ZgEvCsOQuiTd1B6NBmg_R_p7hVWw")) { phase in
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
                        .frame(width: 80, height: 80)
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(Color.white, lineWidth: 4)
                        )

                        Circle()
                            .fill(Color(red: 0, green: 0.94, blue: 1))
                            .frame(width: 24, height: 24)
                            .overlay(
                                Circle()
                                    .stroke(Color.white, lineWidth: 2)
                            )
                            .overlay(
                                Image(systemName: "checkmark.seal.fill")
                                    .font(.system(size: 12))
                                    .foregroundColor(.black)
                            )
                            .offset(x: 4, y: 4)
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("K-DROID_99")
                            .font(.system(size: 20, weight: .black))
                            .foregroundColor(.white)

                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 12))
                                .foregroundColor(Color(red: 1, green: 0.92, blue: 0.23))

                            Text("4.9 评分")
                                .font(.system(size: 10, weight: .black))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(Color.black.opacity(0.3))
                        )
                    }
                }

                // Trade Items
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("TA 想要")
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))

                        Text("赛博朋克 V1")
                            .font(.system(size: 14, weight: .black))
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.black, lineWidth: 2)
                            )
                            .shadow(color: .black, radius: 0, x: 4, y: 4)
                    )

                    VStack(alignment: .leading, spacing: 4) {
                        Text("TA 拥有")
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(.black)

                        Text("黄金机甲 G")
                            .font(.system(size: 14, weight: .black))
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(red: 0, green: 0.94, blue: 1))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.black, lineWidth: 2)
                            )
                            .shadow(color: .black, radius: 0, x: 4, y: 4)
                    )
                }

                // Action Button
                Button(action: {}) {
                    Text("发起交换")
                        .font(.system(size: 20, weight: .black))
                        .italic()
                        .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.black, lineWidth: 2)
                                )
                                .shadow(color: .black, radius: 0, x: 6, y: 6)
                        )
                }
                .buttonStyle(PressButtonStyle())
            }
            .padding(24)
        }
    }

    var nearbyPlayersSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Image(systemName: "location.fill")
                    .font(.system(size: 20))
                    .foregroundColor(Color(red: 0, green: 0.94, blue: 1))

                Text("附近玩家")
                    .font(.system(size: 18, weight: .black))
                    .italic()
                    .foregroundColor(.white)
            }

            VStack(spacing: 16) {
                NearbyPlayerRow(
                    url: "https://lh3.googleusercontent.com/aida-public/AB6AXuDAM1KYLkxnqaP3GBXQTImFxCp3S5MAgEYLVn2psggwNCGLLboAvDaKDf9dkrE6-xo9rl4uRFTysJC3L7ATL1VU3o_9ZUeB2QFsmLoS1l3C8XeYUE1WPsvLJPotLogRbaCXXBCBtDNH6kwKTTEhMb9kBpgPIVnJbi1jJFoXPeuh6CPUWZT0PeKe2TgyZeqltLrlDqHlWtO-qxbhlnNUtuK764qE_Q0GiN-jvJmZhvekHbevjmdga8dNTKd3Oaqh12vlChimPz2jEho",
                    name: "霓虹猫_X",
                    distance: "0.4 km"
                )

                NearbyPlayerRow(
                    url: "https://lh3.googleusercontent.com/aida-public/AB6AXuD4Zfcv2QYpwRlCfnPukvGh-dui_EG5hyULN8XbzqyGJpC9nqBAcBBHxvePc7gkYd7VieZAxARGBghnrc73Yq3efcU-EaqOXsuPnpUzpRkeKyXZRka8VSkCZRKTSPVi5zXsIvbbnnawBs89r9aStvO6hMNJKAcCg4OvMLCKhQ-AU3mnubWYZt0cjbkptuyq0Hksak0Nkf1SY6HG-EB-en0beeh-ky3a4s330lWnLQKLbN949GT5r96GXp84MNscIRoi2HZDlAYHJuA",
                    name: "玩具之王_02",
                    distance: "1.2 km"
                )
            }
        }
    }
}

enum ViewTab: Hashable {
    case favorites
    case wishlist
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 12, weight: .black))
                .foregroundColor(isSelected ? .white : Color.white.opacity(0.5))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(isSelected ? Color(red: 0.96, green: 0.15, blue: 0.55) : Color.clear)
                )
        }
    }
}

struct TradingCard: View {
    let url: String?
    let name: String
    let series: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack(alignment: .topLeading) {
                AsyncImage(url: URL(string: url ?? "")) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    case .failure, .empty:
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                    @unknown default:
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                    }
                }
                .frame(width: 180, height: 180)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.white.opacity(0.1), lineWidth: 2)
                )

                Text("已拥有")
                    .font(.system(size: 10, weight: .black))
                    .italic()
                    .foregroundColor(.black)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color(red: 0, green: 0.94, blue: 1))
                    )
                    .padding(8)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.system(size: 14, weight: .black))
                    .foregroundColor(.white)
                    .lineLimit(1)

                Text("系列: \(series)")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Color(red: 0.96, green: 0.15, blue: 0.55))
            }
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 0.09, green: 0.09, blue: 0.09))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white, lineWidth: 3)
                )
                .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55), radius: 0, x: 6, y: 6)
        )
        .frame(width: 180)
    }
}

struct NearbyPlayerRow: View {
    let url: String
    let name: String
    let distance: String

    var body: some View {
        HStack {
            HStack(spacing: 12) {
                AsyncImage(url: URL(string: url)) { phase in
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
                .frame(width: 56, height: 56)
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color(red: 0, green: 0.94, blue: 1), lineWidth: 3)
                )

                VStack(alignment: .leading, spacing: 4) {
                    Text(name)
                        .font(.system(size: 14, weight: .black))
                        .foregroundColor(.white)

                    Text("距离 \(distance)")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(Color(red: 0, green: 0.94, blue: 1))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color(red: 0, green: 0.94, blue: 1).opacity(0.1))
                        )
                }

                Spacer()

                Button(action: {}) {
                    Text("查看清单")
                        .font(.system(size: 12, weight: .black))
                        .italic()
                        .foregroundColor(.black)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.black, lineWidth: 2)
                                )
                                .shadow(color: Color(red: 0.96, green: 0.15, blue: 0.55), radius: 0, x: 3, y: 3)
                        )
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 0.09, green: 0.09, blue: 0.09))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.1), lineWidth: 2)
                    )
            )
        }
    }
}

struct PressButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .offset(y: configuration.isPressed ? 4 : 0)
    }
}

// 毛玻璃效果视图
struct UIBlurEffectView: UIViewRepresentable {
    let effect: UIBlurEffect

    func makeUIView(context: Context) -> UIVisualEffectView {
        UIVisualEffectView(effect: effect)
    }

    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {
        uiView.effect = effect
    }
}

// 缩放按钮样式
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

#Preview {
    Favorite()
}

