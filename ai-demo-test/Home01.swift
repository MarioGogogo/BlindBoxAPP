//
//  Home01.swift
//  ai-demo-test
//
//  盲盒首页 - 潮玩交易平台
//

import SwiftUI

struct Home01: View {
    @State private var searchText: String = ""
    @State private var selectedTab: Int = 0
    @FocusState private var isSearchFocused: Bool

    // MARK: - 颜色定义
    private let primaryColor = Color(red: 244/255, green: 37/255, blue: 140/255)
    private let secondaryColor = Color(red: 0/255, green: 242/255, blue: 255/255)
    private let accentColor = Color(red: 255/255, green: 234/255, blue: 0/255)
    private let backgroundDark = Color(red: 13/255, green: 6/255, blue: 10/255)
    private let surfaceDark = Color(red: 26/255, green: 13/255, blue: 20/255)
    private let white05 = Color.white.opacity(0.05)
    private let white10 = Color.white.opacity(0.1)
    private let white20 = Color.white.opacity(0.2)
    private let white40 = Color.white.opacity(0.4)
    private let green400 = Color(red: 74/255, green: 222/255, blue: 128/255)
    
    // 是否显示登录页面
    @State private var showLogin = false

    var body: some View {
        ZStack(alignment: .bottom) {
            // 主背景
            backgroundDark
                .ignoresSafeArea()

            // 根据状态显示不同页面
            if showLogin {
                // 登录页面（无底部导航栏）- 从左侧滑入
                Login03()
                    .transition(.asymmetric(
                        insertion: .move(edge: .leading).combined(with: .opacity),
                        removal: .move(edge: .trailing).combined(with: .opacity)
                    ))
            } else if selectedTab == 3 {
                // 收藏页面
                Favorite()
            } else if selectedTab == 4 {
                // 个人中心页面
                ProfileCenter(onLogout: {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                        showLogin = true
                    }
                })
            } else {
                // 首页内容
                ScrollView {
                    VStack(spacing: 0) {
                        // 实时行情跑马灯
                        marqueeTicker

                        // 用户信息头部
                        userInfoHeader

                        // 搜索框
                        searchBar

                        // 热门系列
                        popularSeriesSection
                            .padding(.top, 32)

                        // 直播拆盒
                        liveSection
                            .padding(.top, 32)

                        // 底部占位
                        Color.clear
                            .frame(height: 120)
                    }
                }
                .scrollIndicators(.hidden)
                .contentShape(Rectangle())
                .onTapGesture {
                    // 点击空白区域收起键盘
                    isSearchFocused = false
                }
            }
            
            // 底部导航栏（仅在非登录页面显示）
            if !showLogin {
                VStack {
                    Spacer()
                    bottomNavigationBar
                }
                .ignoresSafeArea(.keyboard)
            }
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - 实时行情跑马灯
    private var marqueeTicker: some View {
        MarqueeView {
            HStack(spacing: 32) {
                // 左侧标签
                HStack(spacing: 6) {
                    Text("实时行情")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(.black)
                        .italic()
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 4))

                    Text("LIVE")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(.white)
                }

                // 行情数据
                ForEach(tickerItems, id: \.self) { item in
                    HStack(spacing: 4) {
                        Text(item.symbol)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                        Text(item.price)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(item.color)
                    }
                }
            }
        }
        .frame(height: 36)
        .background(Color.black.opacity(0.6))
        .overlay(
            Rectangle()
                .fill(Color.white.opacity(0.05))
                .frame(height: 1),
            alignment: .bottom
        )
    }

    // MARK: - 跑马灯数据
    private let tickerItems: [TickerItem] = [
        TickerItem(symbol: "SKULLPANDA", price: "¥1,280 ↑4%", color: Color(red: 74/255, green: 222/255, blue: 128/255)),
        TickerItem(symbol: "DIMOO", price: "¥840 ↓2%", color: Color(red: 244/255, green: 37/255, blue: 140/255)),
        TickerItem(symbol: "MOLLY", price: "¥2,450 ↑12%", color: Color(red: 74/255, green: 222/255, blue: 128/255)),
        TickerItem(symbol: "HIRONO", price: "¥1,100 ↑8%", color: Color(red: 74/255, green: 222/255, blue: 128/255))
    ]

    // MARK: - 用户信息头部
    private var userInfoHeader: some View {
        HStack {
            // 用户头像和等级
            HStack(spacing: 12) {
                // 头像边框
                ZStack {
                    Circle()
                        .strokeBorder(primaryColor.opacity(0.3), lineWidth: 2)
                        .frame(width: 44, height: 44)

                    Circle()
                        .strokeBorder(primaryColor, lineWidth: 2)
                        .frame(width: 40, height: 40)
                        .overlay(
                            AsyncImage(url: URL(string: "https://lh3.googleusercontent.com/aida-public/AB6AXuBwjgwMqjisbm_5TusrMnLaHIBVc7sarbBJhPlxL8G7YM0oUrXaIv6TGHOdyvYVcPxvProqqqtfJpxF0Z2b-DUBjj699PvCZWv4hu8F6WqAonTzvtxFSjtgUy_0uUnTJVqzlOSSGBmcBLAOZ7RNlxKU-eDOmjstx2tgzB2IBgJMJZXs3GXqeKpKuvlJt_P6ww7LxdAa2utSgpRLkHtpEuoI1G8LQF4Mq-cSxx2mVXd9QXaajCNHx6gEBh0u-uJCbQCXnkW85aoOpCE")) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                Circle()
                                    .fill(Color.gray)
                                    .overlay(
                                        Image(systemName: "person.fill")
                                            .foregroundColor(.white)
                                    )
                            }
                            .frame(width: 36, height: 36)
                            .clipShape(Circle())
                        )
                        .overlay(
                            Circle()
                                .stroke(primaryColor.opacity(0.2), lineWidth: 4)
                        )
                }

                // 用户信息
                VStack(alignment: .leading, spacing: 2) {
                    Text("超级收藏家")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(primaryColor)
                        .tracking(2)

                    /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Container@*/VStack/*@END_MENU_TOKEN@*/ {
                        Text("潮流主理人_2024")
                            .font(.system(size: 16, weight: .black))
                            .foregroundColor(.white)
                            .tracking(-0.5)
                    }
                }
            }
           Spacer()

            // 金币余额
            HStack(spacing: 6) {
                Image(systemName: "visionpro.circle")
                    .font(.system(size: 20))
                    .foregroundColor(accentColor)

                Text("12,580")
                    .font(.system(size: 14, weight: .black))
                    .foregroundColor(.white)
                    .italic()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(surfaceDark)
                    .overlay(
                        Capsule()
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 8)
    }

    // MARK: - 搜索框
    private var searchBar: some View {
        HStack(spacing: 12) {
            Image(systemName: "search")
                .font(.system(size: 20))
                .foregroundColor(white40)
                .padding(.leading, 16)

            TextField("搜系列、搜博主、搜潮玩...", text: $searchText)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
                .accentColor(primaryColor)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                .focused($isSearchFocused)

            Spacer()
        }
        .frame(height: 56)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(surfaceDark)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                )
        )
        .padding(.horizontal, 16)
    }

    // MARK: - 热门系列 Section
    private var popularSeriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 标题
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text("/")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(primaryColor)
                            .italic()

                        Text("热门系列")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(.white)
                            .italic()
                    }

                    Rectangle()
                        .fill(primaryColor)
                        .frame(width: 48, height: 4)
                        .clipShape(RoundedRectangle(cornerRadius: 2))
                }

                Spacer()

                Text("查看全部")
                    .font(.system(size: 11, weight: .black))
                    .foregroundColor(primaryColor)
                    .tracking(1)
                    .overlay(
                        Rectangle()
                            .fill(primaryColor.opacity(0.2))
                            .frame(height: 2),
                        alignment: .bottom
                    )
            }
            .padding(.horizontal, 16)

            // 横向滚动卡片
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(seriesData) { series in
                        SeriesCard(series: series)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }

    // MARK: - 直播拆盒 Section
    private var liveSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 标题
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text("/")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(secondaryColor)
                            .italic()

                        Text("直播拆盒")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(.white)
                            .italic()
                    }

                    Rectangle()
                        .fill(secondaryColor)
                        .frame(width: 48, height: 4)
                        .clipShape(RoundedRectangle(cornerRadius: 2))
                }

                Spacer()

                // Live 标记
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color(red: 220/255, green: 38/255, blue: 38/255))
                        .frame(width: 6, height: 6)

                    Text("LIVE NOW")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(Color(red: 220/255, green: 38/255, blue: 38/255))
                        .italic()
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(
                    Capsule()
                        .fill(Color(red: 220/255, green: 38/255, blue: 38/255).opacity(0.2))
                        .overlay(
                            Capsule()
                                .stroke(Color(red: 220/255, green: 38/255, blue: 38/255).opacity(0.3), lineWidth: 1)
                        )
                )
            }
            .padding(.horizontal, 16)

            // 网格布局
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 12),
                GridItem(.flexible(), spacing: 12)
            ], spacing: 12) {
                ForEach(liveData) { live in
                    LiveCard(live: live)
                }
            }
            .padding(.horizontal, 16)
        }
    }

    // MARK: - 底部导航栏
    private var bottomNavigationBar: some View {
        VStack(spacing: 0) {
            // 导航栏主体
            HStack(spacing: 0) {
                // 首页
                NavBarItem(
                    icon: "house.fill",
                    label: "首页",
                    isSelected: selectedTab == 0,
                    color: primaryColor
                )
                .onTapGesture {
                    withAnimation(.spring(response: 0.3)) {
                        selectedTab = 0
                    }
                }

                // 市场
                NavBarItem(
                    icon: "storefront.fill",
                    label: "市场",
                    isSelected: selectedTab == 1,
                    color: primaryColor
                )
                .onTapGesture {
                    withAnimation(.spring(response: 0.3)) {
                        selectedTab = 1
                    }
                }

                // 交易按钮（居中凸起）
                Button(action: {
                    withAnimation(.spring(response: 0.3)) {
                        selectedTab = 2
                    }
                }) {
                    VStack(spacing: 4) {
                        ZStack {
                            // 发光效果
                            Circle()
                                .fill(primaryColor.opacity(0.3))
                                .blur(radius: 20)
                                .frame(width: 70, height: 70)

                            // 按钮主体
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [primaryColor, Color(red: 255/255, green: 105/255, blue: 180/255)]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )

                                Image(systemName: "plus")
                                    .font(.system(size: 28, weight: .black))
                                    .foregroundColor(.white)
                            }
                            .frame(width: 56, height: 56)
                            .shadow(color: primaryColor.opacity(0.5), radius: 15, x: 0, y: 5)
                            .overlay(
                                Circle()
                                    .stroke(backgroundDark, lineWidth: 4)
                            )
                        }
                        .offset(y: -20)

                        Text("交易")
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(selectedTab == 2 ? primaryColor : .white.opacity(0.4))
                            .offset(y: -16)
                    }
                }
                .frame(width: 80)

                // 收藏
                NavBarItem(
                    icon: "heart.fill",
                    label: "收藏",
                    isSelected: selectedTab == 3,
                    color: primaryColor
                )
                .onTapGesture {
                    selectedTab = 3
                }

                // 个人中心
                NavBarItem(
                    icon: "person.crop.circle.fill",
                    label: "个人中心",
                    isSelected: selectedTab == 4,
                    color: primaryColor
                )
                .onTapGesture {
                    withAnimation(.spring(response: 0.3)) {
                        selectedTab = 4
                    }
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 70)
            .background(
                RoundedRectangle(cornerRadius: 35)
                    .fill(
                        Color(red: 26/255, green: 13/255, blue: 20/255)
                            .opacity(0.95)
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 35)
                    .stroke(Color(red: 244/255, green: 37/255, blue: 140/255).opacity(0.2), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.5), radius: 20, x: 0, y: 10)
            .padding(.horizontal, 16)
        }
        .padding(.bottom, 8)
    }
}

// MARK: - 系列卡片
struct SeriesCard: View {
    let series: SeriesData

    private let primaryColor = Color(red: 244/255, green: 37/255, blue: 140/255)
    private let secondaryColor = Color(red: 0/255, green: 242/255, blue: 255/255)
    private let accentColor = Color(red: 255/255, green: 234/255, blue: 0/255)
    private let surfaceDark = Color(red: 26/255, green: 13/255, blue: 20/255)
    private let white05 = Color.white.opacity(0.05)

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // 图片区域
            ZStack(alignment: .topLeading) {
                // 背景图
                AsyncImage(url: URL(string: series.imageUrl)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(red: 60/255, green: 30/255, blue: 50/255),
                                    Color(red: 40/255, green: 20/255, blue: 35/255)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 24))
                                .foregroundColor(.white.opacity(0.3))
                        )
                }
                .frame(width: 260, height: 208)
                .clipShape(RoundedRectangle(cornerRadius: 24))

                // 渐变遮罩
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [.clear, .black, .black.opacity(0.2)]),
                            startPoint: .center,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 260, height: 208)
                    .clipShape(RoundedRectangle(cornerRadius: 24))

                // 标签
                Text(series.badge)
                    .font(.system(size: 11, weight: .black))
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(series.badgeColor == "primary" ? primaryColor : secondaryColor)
                            .shadow(color: (series.badgeColor == "primary" ? primaryColor : secondaryColor).opacity(0.5), radius: 8)
                    )
                    .padding(.top, 12)
                    .padding(.leading, 12)

                // 底部头像
                VStack {
                    Spacer()
                    HStack(spacing: -8) {
                        ForEach(0..<min(series.avatarUrls.count, 2), id: \.self) { index in
                            AsyncImage(url: URL(string: series.avatarUrls[index])) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                Circle()
                                    .fill(Color.gray.opacity(0.5))
                            }
                            .frame(width: 24, height: 24)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(Color.black, lineWidth: 2)
                            )
                        }
                    }
                    .padding(.bottom, 12)
                    .padding(.leading, 12)
                }
                .frame(width: 260, height: 208, alignment: .bottomLeading)
            }

            // 底部信息
            VStack(alignment: .leading, spacing: 4) {
                Text(series.title)
                    .font(.system(size: 18, weight: .black))
                    .foregroundColor(.white)
                    .lineLimit(1)

                HStack {
                    Text(series.subtitle)
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(series.subtitleColor == "primary" ? primaryColor : secondaryColor)
                        .textCase(.uppercase)

                    Spacer()

                    Text(series.price)
                        .font(.system(size: 20, weight: .black))
                        .foregroundColor(accentColor)
                }
            }
            .padding(.horizontal, 8)
        }
        .padding(12)
        .frame(width: 260)
        .background(
            RoundedRectangle(cornerRadius: 32)
                .fill(surfaceDark)
                .overlay(
                    RoundedRectangle(cornerRadius: 32)
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                )
        )
    }
}

// MARK: - 直播卡片
struct LiveCard: View {
    let live: LiveData

    private let primaryColor = Color(red: 244/255, green: 37/255, blue: 140/255)
    private let secondaryColor = Color(red: 0/255, green: 242/255, blue: 255/255)
    private let red600 = Color(red: 220/255, green: 38/255, blue: 38/255)

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 图片区域
            ZStack(alignment: .topLeading) {
                // 直播封面图
                AsyncImage(url: URL(string: live.imageUrl)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(red: 60/255, green: 30/255, blue: 50/255),
                                    Color(red: 40/255, green: 20/255, blue: 35/255)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .overlay(
                            Image(systemName: "video.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.white.opacity(0.3))
                        )
                }
                .frame(height: 170)
                .clipped()

                // 渐变遮罩
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [.clear, .black.opacity(0.3), .black.opacity(0.1)]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(height: 170)

                // 顶部标签
                HStack(spacing: 6) {
                    HStack(spacing: 4) {
                        Circle()
                            .fill(.white)
                            .frame(width: 5, height: 5)

                        Text("直播中")
                            .font(.system(size: 10, weight: .black))
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(red600)
                    .clipShape(RoundedRectangle(cornerRadius: 4))

                    Text(live.viewerCount)
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.black.opacity(0.5))
                        .blur(radius: 0.1)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }
                .padding(.top, 12)
                .padding(.leading, 12)

                // 底部信息
                VStack(alignment: .leading, spacing: 8) {
                    Spacer()

                    Text(live.title)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)

                    HStack(spacing: 8) {
                        // 主播头像
                        AsyncImage(url: URL(string: live.avatarUrl)) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Circle()
                                .fill(Color.gray.opacity(0.5))
                        }
                        .frame(width: 24, height: 24)
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(live.borderColor == "primary" ? primaryColor : secondaryColor, lineWidth: 2)
                        )

                        Text(live.username)
                            .font(.system(size: 10, weight: .black))
                            .foregroundColor(.white.opacity(0.9))
                    }
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 12)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.white.opacity(0.05), lineWidth: 1)
        )
    }
}

// MARK: - 导航栏项
struct NavBarItem: View {
    let icon: String
    let label: String
    let isSelected: Bool
    let color: Color

    private let primaryColor = Color(red: 244/255, green: 37/255, blue: 140/255)
    private let unselectedColor = Color.white.opacity(0.4)

    var body: some View {
        VStack(spacing: 4) {
            ZStack {
                if isSelected {
                    Circle()
                        .fill(primaryColor.opacity(0.3))
                        .frame(width: 4, height: 4)
                        .offset(y: -18)
                        .transition(.scale.combined(with: .opacity))
                }

                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? primaryColor : unselectedColor)
                    .scaleEffect(isSelected ? 1.1 : 1.0)
            }

            Text(label)
                .font(.system(size: 10, weight: .black))
                .foregroundColor(isSelected ? primaryColor : unselectedColor)
                .tracking(0.5)
        }
        .frame(maxWidth: .infinity)
        .animation(.spring(response: 0.3), value: isSelected)
    }
}

// MARK: - 数据模型
struct SeriesData: Identifiable {
    let id = UUID()
    let imageUrl: String
    let badge: String
    let badgeColor: String
    let avatarUrls: [String]
    let title: String
    let subtitle: String
    let subtitleColor: String
    let price: String
}

struct LiveData: Identifiable {
    let id = UUID()
    let imageUrl: String
    let viewerCount: String
    let title: String
    let avatarUrl: String
    let username: String
    let borderColor: String
}

// MARK: - 示例数据
let seriesData: [SeriesData] = [
    SeriesData(
        imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuDtzt103zOfzUMEM-CRElq4VvDv6g78ngyypnmheAa1xSXhdqPAlSiUEKdu7_3yS-5PWr2gR8YWeIFw7nNjFnMewK27G9fQm6tSXed1i-4YIAqZ-AihG35Scc_ASkOyetHIAEvRM347iySqOuikx-Rc7_KWBBnO4rZYGJ8N7VuAQmgLm9kVr_EsLSIf36cGrAjV6IscYNf2EmuKX-H0xUBRwfFjKRnjsEMAc1_BEDGwHqjPvNPJkfuRLFRhtmA5OSKk0qBMIVWoJYo",
        badge: "限定发售",
        badgeColor: "primary",
        avatarUrls: [
            "https://lh3.googleusercontent.com/aida-public/AB6AXuCkbRTZlxHfEAfeTfa5xzHsvpZJIifdZnvvElP40fkIY54mbBbEKqdCRiutbYsTXc7hHKhGjKWkzXk82Mz-sy1QF87adV34QE0QvSP5u-eA7_4i7oOjvudWtK2BN9S9p7zq5um3vimYIMpPbx24DO9Nr2B2Q9ue6LEAuvjwRhce43iTEr__E52tkJfbUdjuMvg6Qr3T75nvvNzR1UlizY7sXZHQMS6K8AzbOgm-MeeBvH4v9g7z5p_ZwcZ4kVpRI7xhM29TchdOF2U",
            "https://lh3.googleusercontent.com/aida-public/AB6AXuB8Gh7Cuhfh6xKM7zaVZTwjfS1PveXjED0PiQA-kjUXYwYlD54nNpkzQnvuTWUrBMVZ2Ad_PdXKn01wFFfjlF1Xyi4ezbAMWyJG6Mk26jG49OQWlGFMtJuoTUfaMTaWpr6XuWynGOewzx7MwWuAyc-hkSdrGUOPoCsJb-BCP9sWxrxeY5s9Hunxx_zJKR_xDawRoIGVbY3Tg-NtNthErxdOov8IxNcPqIEykN3A52EXN7ecndCAv7bAPwurS9yP6W6nwrwQzJ9b21o"
        ],
        title: "赛博朋克系列 2.0",
        subtitle: "全球限量 1999 体",
        subtitleColor: "secondary",
        price: "¥699"
    ),
    SeriesData(
        imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuAtBlO_tb2JaXRMtuSg1Kzg6NRSiRXYMlKHbn97eacnsVSXOp9r6DvU6ARZ7-zYqQLdUdG6FLbCqRwhYqVapWol4XvyRzObI_Zmq_1JX0YCbX8rYL0mqUbs2bKXeBxPRBRdxLzxhQvNK3EoR7h0kz356BHm93Vsrrky4DkJ6Mel4dS2MuO0OnQKb2Gas5UvS4W7PQakoQPgNNTOg0yT8pbkKPtDHM7fLgQgnbU47_tTrsMVDhXO6VLjWs6wlvNUIj4PtQH_OHsTuP0",
        badge: "超高人气",
        badgeColor: "secondary",
        avatarUrls: [
            "https://lh3.googleusercontent.com/aida-public/AB6AXuCkbRTZlxHfEAfeTfa5xzHsvpZJIifdZnvvElP40fkIY54mbBbEKqdCRiutbYsTXc7hHKhGjKWkzXk82Mz-sy1QF87adV34QE0QvSP5u-eA7_4i7oOjvudWtK2BN9S9p7zq5um3vimYIMpPbx24DO9Nr2B2Q9ue6LEAuvjwRhce43iTEr__E52tkJfbUdjuMvg6Qr3T75nvvNzR1UlizY7sXZHQMS6K8AzbOgm-MeeBvH4v9g7z5p_ZwcZ4kVpRI7xhM29TchdOF2U"
        ],
        title: "星际漫游 联名款",
        subtitle: "艺术家限定",
        subtitleColor: "primary",
        price: "¥1,280"
    )
]

let liveData: [LiveData] = [
    LiveData(
        imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuBeS0n8Kd_lbh-EwewIrsSYQop9cncnJ39CPytrm8TXQoqVBs7oIKdSdVaQni7Eh8fjLAxlj8_tpYzoJs5bOY8sRluNJngXdCy2OcQjSzaz79hOI3eqsnuuYb1wk-TaNf7o6U60FDtYiBSovXl6F647aj18bNsbXCEFBNl4CF5GfsZCkJdJZB5VCyITUkTbMRcghB_fe6Ducg3qT3Yj_hCDTYvoSoE6h1KvJNVL0oCPVazYdxtB4_y0Y4Dn5eTJ4tMY_6imVhL8YTE",
        viewerCount: "2.1k",
        title: "又是隐藏款！这种运气谁懂啊？",
        avatarUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCkbRTZlxHfEAfeTfa5xzHsvpZJIifdZnvvElP40fkIY54mbBbEKqdCRiutbYsTXc7hHKhGjKWkzXk82Mz-sy1QF87adV34QE0QvSP5u-eA7_4i7oOjvudWtK2BN9S9p7zq5um3vimYIMpPbx24DO9Nr2B2Q9ue6LEAuvjwRhce43iTEr__E52tkJfbUdjuMvg6Qr3T75nvvNzR1UlizY7sXZHQMS6K8AzbOgm-MeeBvH4v9g7z5p_ZwcZ4kVpRI7xhM29TchdOF2U",
        username: "拆盒美少女",
        borderColor: "primary"
    ),
    LiveData(
        imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuBdel0bGMgGCsP0rZvAN2BHg92RyZBJ6nRGICsvumwCPy0-FGqgN_Pqm3mh2Njgz68ns_S-0Q9vZwYXqQhxhsAJzYEJ1UCqRQGW6_f1IXJ7k73DP4rVxWfDg04_-u3ko-yLEfx0sjuilyCXHXOx7n2aaRDHNj5bS4nNUT2K8XQsYTDlXNY0AGAelgwkAWUrrocriOtVipogvp_3EAKZ3dzKZvD3UjRMznmHfwnc61qc6UwKU_5mlerUgRxc4B2-RRcRINAUmDtlwwo",
        viewerCount: "1.5k",
        title: "整箱端盒现场拆！惊喜不断",
        avatarUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuB8Gh7Cuhfh6xKM7zaVZTwjfS1PveXjED0PiQA-kjUXYwYlD54nNpkzQnvuTWUrBMVZ2Ad_PdXKn01wFFfjlF1Xyi4ezbAMWyJG6Mk26jG49OQWlGFMtJuoTUfaMTaWpr6XuWynGOewzx7MwWuAyc-hkSdrGUOPoCsJb-BCP9sWxrxeY5s9Hunxx_zJKR_xDawRoIGVbY3Tg-NtNthErxdOov8IxNcPqIEykN3A52EXN7ecndCAv7bAPwurS9yP6W6nwrwQzJ9b21o",
        username: "潮玩收藏家",
        borderColor: "secondary"
    )
]

// MARK: - 跑马灯数据模型
struct TickerItem: Hashable {
    let symbol: String
    let price: String
    let color: Color
}

// MARK: - 高性能跑马灯视图
struct MarqueeView<Content: View>: View {
    let content: () -> Content
    let speed: CGFloat
    let spacing: CGFloat
    
    @State private var contentWidth: CGFloat = 0
    @State private var animationOffset: CGFloat = 0
    
    init(
        speed: CGFloat = 50,
        spacing: CGFloat = 100,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.speed = speed
        self.spacing = spacing
        self.content = content
    }
    
    var body: some View {
        GeometryReader { geometry in
            TimelineView(.animation(minimumInterval: 1/60)) { timeline in
                let totalWidth = contentWidth + spacing
                let elapsedTime = timeline.date.timeIntervalSinceReferenceDate
                let rawOffset = CGFloat(elapsedTime) * speed
                let offset = totalWidth > 0 ? -(rawOffset.truncatingRemainder(dividingBy: totalWidth)) : 0
                
                HStack(spacing: spacing) {
                    // 第一份内容
                    content()
                        .fixedSize()
                        .background(
                            GeometryReader { contentGeo in
                                Color.clear
                                    .onAppear {
                                        contentWidth = contentGeo.size.width
                                    }
                                    .onChange(of: contentGeo.size.width) { _, newWidth in
                                        contentWidth = newWidth
                                    }
                            }
                        )
                    
                    // 第二份内容（无缝循环）
                    content()
                        .fixedSize()
                    
                    // 第三份内容（确保无缝）
                    content()
                        .fixedSize()
                }
                .offset(x: offset)
            }
            .frame(width: geometry.size.width, alignment: .leading)
            .clipped()
        }
    }
}

// MARK: - 占位图视图（用于替代 AsyncImage 避免预览超时）
struct PlaceholderImage: View {
    let width: CGFloat?
    let height: CGFloat?
    let cornerRadius: CGFloat
    
    init(width: CGFloat? = nil, height: CGFloat? = nil, cornerRadius: CGFloat = 0) {
        self.width = width
        self.height = height
        self.cornerRadius = cornerRadius
    }
    
    var body: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 60/255, green: 30/255, blue: 50/255),
                        Color(red: 40/255, green: 20/255, blue: 35/255)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(width: width, height: height)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                Image(systemName: "photo")
                    .font(.system(size: 24))
                    .foregroundColor(.white.opacity(0.3))
            )
    }
}

// MARK: - 预览
#Preview {
    Home01()
}
