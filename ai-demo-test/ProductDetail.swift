//
//  ProductDetail.swift
//  ai-demo-test
//
//  Created by hero on 2026/1/11.
//

import SwiftUI

// MARK: - 颜色扩展（使用 Login01.swift 中定义的 Color.init(hex:)）
private struct ColorPalette {
    static let cyan = Color(hex: "25d1f4")
    static let pink = Color(hex: "ff2d55")
    static let yellow = Color(hex: "faff00")
    static let bgDark = Color(hex: "0a0a0c")
    static let cardDark = Color(hex: "16161a")
}

// MARK: - 玻璃拟态卡片
struct GlassPanelModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.ultraThinMaterial)
                    .opacity(0.3)
            )
            .background(Color.white.opacity(0.03))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
            )
    }
}

extension View {
    func glassPanel() -> some View {
        modifier(GlassPanelModifier())
    }
}

// MARK: - 自定义按钮样式
struct NeonCyanButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(
                LinearGradient(
                    colors: [ColorPalette.cyan, Color(hex: "00a8e8")],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .foregroundColor(.black)
            .font(.system(size: 16, weight: .black, design: .default))
            .italic()
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

struct OutlineButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(Color.white.opacity(0.05))
            .foregroundColor(.white.opacity(0.6))
            .font(.system(size: 14, weight: .black, design: .default))
            .italic()
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: - 标签组件
struct TagView: View {
    let text: String
    let bgColor: Color
    let textColor: Color

    var body: some View {
        Text(text)
            .font(.system(size: 10, weight: .black, design: .default))
            .italic()
            .foregroundColor(textColor)
            .padding(.horizontal, 12)
            .padding(.vertical, 4)
            .background(bgColor)
            .clipShape(RoundedRectangle(cornerRadius: 2))
    }
}

// MARK: - 概率卡片组件
struct ProbabilityCard: View {
    let icon: String
    let title: String
    let percent: String
    let color: Color
    let isHighlighted: Bool
    let hasGlow: Bool

    init(icon: String, title: String, percent: String, color: Color, isHighlighted: Bool = false, hasGlow: Bool = false) {
        self.icon = icon
        self.title = title
        self.percent = percent
        self.color = color
        self.isHighlighted = isHighlighted
        self.hasGlow = hasGlow
    }

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.1))
                    .frame(width: 48, height: 48)

                Circle()
                    .stroke(color.opacity(hasGlow ? 0.3 : 0.1), lineWidth: 1)
                    .frame(width: 48, height: 48)

                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(hasGlow ? color : color.opacity(0.4))
            }
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(color.opacity(0.2), lineWidth: 1)
            )

            Text(title)
                .font(.system(size: 10, weight: .bold, design: .default))
                .foregroundColor(.white.opacity(0.4))

            Text(percent)
                .font(.system(size: 18, weight: .black, design: .default))
                .italic()
                .foregroundColor(hasGlow ? color : .white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .glassPanel()
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - 柱状图组件
struct MarketChartView: View {
    let data: [(height: CGFloat, color: Color, isHot: Bool)]
    let weekDays = ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"]
    
    var body: some View {
        VStack(spacing: 16) {
            // 图表区域
            GeometryReader { geometry in
                let barWidth = (geometry.size.width - CGFloat(data.count - 1) * 8) / CGFloat(data.count)
                let maxHeight = geometry.size.height - 30 // 留出 HOT 标签空间
                
                HStack(alignment: .bottom, spacing: 8) {
                    ForEach(0..<min(data.count, weekDays.count), id: \.self) { index in
                        VStack(spacing: 4) {
                            // HOT标签
                            if data[index].isHot {
                                Text("HOT")
                                    .font(.system(size: 9, weight: .black, design: .default))
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(ColorPalette.cyan)
                                    .clipShape(RoundedRectangle(cornerRadius: 4))
                            } else {
                                Color.clear.frame(height: 20)
                            }
                            
                            // 柱状图
                            ZStack {
                                // 发光效果（仅用于 HOT 柱子）
                                if data[index].isHot {
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(data[index].color)
                                        .blur(radius: 10)
                                        .opacity(0.5)
                                }
                                
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(data[index].color)
                            }
                            .frame(width: barWidth, height: data[index].height * maxHeight)
                        }
                    }
                }
            }
            .frame(height: 150)
            
            // 底部标签
            HStack {
                ForEach(0..<min(data.count, weekDays.count), id: \.self) { index in
                    Text(weekDays[index])
                        .font(.system(size: 10, weight: .bold, design: .default))
                        .foregroundColor(data[index].isHot ? ColorPalette.cyan : .white.opacity(0.3))
                    
                    if index < min(data.count, weekDays.count) - 1 {
                        Spacer()
                    }
                }
            }
        }
        .padding(16)
    }
}

// MARK: - 信任标签组件
struct TrustTag: View {
    let icon: String
    let title: String
    let color: Color

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundColor(color)

            Text(title)
                .font(.system(size: 11, weight: .bold, design: .default))
                .foregroundColor(.white.opacity(0.6))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(ColorPalette.cardDark)
        .clipShape(Capsule())
        .overlay(
            Capsule()
                .stroke(Color.white.opacity(0.05), lineWidth: 1)
        )
    }
}

// MARK: - 主视图
struct ProductDetail: View {
    @State private var isFavorite: Bool = false

    private let chartData: [(height: CGFloat, color: Color, isHot: Bool)] = [
        (0.35, ColorPalette.pink, false),           // MON - 粉色
        (0.50, ColorPalette.cyan.opacity(0.7), false),  // TUE - 青色
        (0.45, ColorPalette.cyan.opacity(0.6), false),  // WED - 青色
        (0.70, ColorPalette.pink, false),           // THU - 粉色
        (0.60, ColorPalette.pink.opacity(0.8), false),  // FRI - 粉色
        (0.75, ColorPalette.cyan.opacity(0.8), false),  // SAT - 青色
        (1.0, ColorPalette.cyan, true)              // SUN - 青色 + HOT
    ]

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 背景
                ColorPalette.bgDark
                    .ignoresSafeArea()

                // 渐变网格背景
                RadialGradient(
                    gradient: Gradient(colors: [
                        ColorPalette.cyan.opacity(0.08),
                        Color.clear
                    ]),
                    center: .topLeading,
                    startRadius: 0,
                    endRadius: geometry.size.width * 0.8
                )
                .ignoresSafeArea()

                RadialGradient(
                    gradient: Gradient(colors: [
                        ColorPalette.pink.opacity(0.05),
                        Color.clear
                    ]),
                    center: .topTrailing,
                    startRadius: 0,
                    endRadius: geometry.size.width * 0.8
                )
                .ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 0) {
                        // 商品图片区域（带下拉放大效果）
                        GeometryReader { imageGeo in
                            let scrollOffset = imageGeo.frame(in: .named("scroll")).minY
                            productImageSection(scrollOffset: scrollOffset)
                        }
                        .frame(height: UIScreen.main.bounds.width * 1.25)

                        // 内容区域
                        VStack(spacing: 24) {
                            // 商品标题和价格
                            productInfoSection

                            // 概率详情
                            probabilitySection

                            // 市场估值走势图
                            marketTrendSection

                            // 信任标签
                            trustTagsSection
                        }
                        .padding(.top, -32)
                        .padding(.bottom, 140)
                        .padding(.horizontal, 24)
                    }
                }
                .coordinateSpace(name: "scroll")
                .ignoresSafeArea()

                // 顶部导航栏
                VStack {
                    topNavigationBar
                    Spacer()
                }
            }
            .overlay(alignment: .bottom) {
                // 底部操作栏 - 固定在安全区域底部
                bottomActionBar
            }
        }
    }

    // MARK: - 商品图片区域（带下拉放大效果）
    private func productImageSection(scrollOffset: CGFloat) -> some View {
        let imageHeight: CGFloat = UIScreen.main.bounds.width * 1.25
        // 计算放大比例：下拉时放大，上滑时保持原样
        let scale: CGFloat = scrollOffset > 0 ? 1 + (scrollOffset / 500) : 1
        let yOffset: CGFloat = scrollOffset > 0 ? -scrollOffset / 2 : 0
        
        return ZStack(alignment: .bottom) {
            // 商品图片
            AsyncImage(url: URL(string: "https://lh3.googleusercontent.com/aida-public/AB6AXuDpOL_nc4yND1R-SO_wnaorCBSlveXq40-6igwVjaZLWr_sX3WOWja_9Im9R06Unembjbf7me5cCXusCy7nK2JeMuFVE9iCIEw_Tpbw7yV7ZyWUMe5WCJ3a5vK9h0spxM77Q9WMo6CSErvaa5VT62qXcV6fWgJNnJayQ9J_vj2kd-RQR49uJZNtDc3YWUw_WBmRgjd5lN7FXzW9zfQQSoaCsCZpjLMHUHoQ5665P7saXoKEmJbDp8uYBLygtvRh1L3KWGFdjM7RCfg")) { phase in
                switch phase {
                case .empty:
                    Rectangle()
                        .fill(Color.white.opacity(0.05))
                        .overlay(
                            ProgressView()
                                .tint(.white)
                        )
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure:
                    Rectangle()
                        .fill(Color.white.opacity(0.05))
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 40))
                                .foregroundColor(.white.opacity(0.3))
                        )
                @unknown default:
                    Rectangle()
                        .fill(Color.white.opacity(0.05))
                }
            }
            .frame(width: UIScreen.main.bounds.width, height: imageHeight)
            .scaleEffect(scale, anchor: .top)
            .offset(y: yOffset)
            .clipped()

            // 渐变遮罩
            LinearGradient(
                colors: [
                    ColorPalette.bgDark.opacity(0),
                    ColorPalette.bgDark.opacity(0.3),
                    ColorPalette.bgDark
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 200)
            .offset(y: 32)

            // 标签
            HStack(spacing: 8) {
                TagView(text: "Series.01", bgColor: ColorPalette.pink, textColor: .white)
                TagView(text: "Limited Edition", bgColor: ColorPalette.cyan, textColor: .black)
            }
            .offset(y: -48)
            .padding(.leading, 16)
        }
        .frame(height: imageHeight + (scrollOffset > 0 ? scrollOffset : 0))
        .clipped()
    }

    // MARK: - 商品信息区域
    private var productInfoSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("SKULLPANDA")
                .font(.system(size: 28, weight: .heavy, design: .default))
                .italic()
                .tracking(-1)
                .foregroundColor(.white)

            Text("漫想私语系列")
                .font(.system(size: 20, weight: .bold, design: .default))
                .foregroundColor(.white.opacity(0.8))

            HStack(alignment: .bottom, spacing: 8) {
                Text("¥89.00")
                    .font(.system(size: 36, weight: .heavy, design: .default))
                    .italic()
                    .tracking(-1)
                    .foregroundColor(ColorPalette.yellow)

                Text("/ PER BOX")
                    .font(.system(size: 14, weight: .bold, design: .default))
                    .foregroundColor(.white.opacity(0.4))
                    .padding(.bottom, 4)

                Spacer()

                // 整盒价格
                HStack(spacing: 4) {
                    Text("整盒")
                        .font(.system(size: 10, weight: .bold, design: .default))
                        .foregroundColor(.white.opacity(0.4))

                    Text("¥1068.00")
                        .font(.system(size: 14, weight: .black, design: .default))
                        .italic()
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
            }
        }
    }

    // MARK: - 概率详情区域
    private var probabilitySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // 标题栏
            HStack {
                RoundedRectangle(cornerRadius: 2)
                    .fill(ColorPalette.cyan)
                    .frame(width: 4, height: 20)

                Text("/ 概率详情")
                    .font(.system(size: 18, weight: .heavy, design: .default))
                    .italic()
                    .foregroundColor(.white)

                Spacer()

                HStack(spacing: 4) {
                    Text("RULES")
                        .font(.system(size: 12, weight: .bold, design: .default))
                        .foregroundColor(ColorPalette.cyan)

                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(ColorPalette.cyan)
                }
            }

            // 卡片
            HStack(spacing: 12) {
                ProbabilityCard(
                    icon: "square.grid.2x2",
                    title: "普通款",
                    percent: "90.0%",
                    color: .white,
                    isHighlighted: false,
                    hasGlow: false
                )

                ProbabilityCard(
                    icon: "diamond",
                    title: "稀有款",
                    percent: "8.5%",
                    color: ColorPalette.cyan,
                    isHighlighted: true,
                    hasGlow: true
                )

                ProbabilityCard(
                    icon: "star",
                    title: "隐藏款",
                    percent: "1.5%",
                    color: ColorPalette.pink,
                    isHighlighted: true,
                    hasGlow: true
                )
            }
        }
    }

    // MARK: - 市场估值走势图区域
    private var marketTrendSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            // 标题栏
            HStack {
                RoundedRectangle(cornerRadius: 2)
                    .fill(ColorPalette.pink)
                    .frame(width: 4, height: 20)

                Text("/ 市场估值走势")
                    .font(.system(size: 18, weight: .heavy, design: .default))
                    .italic()
                    .foregroundColor(.white)

                Spacer()

                HStack(spacing: 4) {
                    Text("+15.8%")
                        .font(.system(size: 16, weight: .black, design: .default))
                        .italic()
                        .foregroundColor(ColorPalette.pink)

                    Image(systemName: "trending.up")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(ColorPalette.pink)
                }
            }

            // 图表卡片
            VStack(spacing: 0) {
                MarketChartView(data: chartData)
            }
            .glassPanel()
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    // MARK: - 信任标签区域
    private var trustTagsSection: some View {
        HStack(spacing: 12) {
            TrustTag(icon: "checkmark.shield.fill", title: "官方正品", color: ColorPalette.cyan)
            TrustTag(icon: "shippingbox.fill", title: "顺丰包邮", color: ColorPalette.pink)
            TrustTag(icon: "bolt.fill", title: "极速转售", color: ColorPalette.yellow)
        }
    }

    // MARK: - 顶部导航栏
    private var topNavigationBar: some View {
        HStack {
            // 返回按钮
            Button(action: {}) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(Color.black.opacity(0.4))
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                    )
            }

            Spacer()

            // 分享和收藏按钮
            HStack(spacing: 12) {
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 20))
                        .foregroundColor(.white)
                        .frame(width: 40, height: 40)
                        .background(Color.black.opacity(0.4))
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                        )
                }

                Button(action: { isFavorite.toggle() }) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 20))
                        .foregroundColor(isFavorite ? ColorPalette.pink : .white)
                        .frame(width: 40, height: 40)
                        .background(Color.black.opacity(0.4))
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                        )
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 8)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(
                colors: [
                    ColorPalette.bgDark.opacity(0.8),
                    Color.clear
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }

    // MARK: - 底部操作栏
    private var bottomActionBar: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                // 咨询按钮
                Button(action: {}) {
                    VStack(spacing: 2) {
                        Image(systemName: "bubble.left.and.bubble.right")
                            .font(.system(size: 20))

                        Text("咨询")
                            .font(.system(size: 9, weight: .bold, design: .default))
                    }
                    .foregroundColor(.white.opacity(0.6))
                    .frame(width: 56, height: 56)
                    .background(Color.white.opacity(0.05))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.05), lineWidth: 1)
                    )
                }

                // 加入心愿单按钮
                Button(action: {}) {
                    Text("加入心愿单")
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                }
                .buttonStyle(OutlineButtonStyle())
                .frame(width: 100)

                // 立即购买按钮 - 占用剩余空间
                Button(action: {}) {
                    Text("立即购买")
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                }
                .buttonStyle(NeonCyanButtonStyle())
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)
            .padding(.bottom, 8)
        }
        .background(
            ColorPalette.bgDark
                .opacity(0.95)
        )
        .overlay(
            Rectangle()
                .fill(Color.white.opacity(0.08))
                .frame(height: 1),
            alignment: .top
        )
    }
}

#Preview {
    ProductDetail()
}
