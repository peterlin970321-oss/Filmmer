//
//  Styles.swift
//  Movie Safer
//
//  Created by 林佳諒 on 2026/6/19.
//

import SwiftUI

// 1. 定義圖像中的霓虹顏色
extension Color {
    static let flimmerDark = Color(red: 0.05, green: 0.08, blue: 0.06) // 非常深的墨綠色背景
    static let flimmerNeonGreen = Color(red: 0.4, green: 1.0, blue: 0.4) // 霓虹綠
    static let flimmerNeonBlue = Color(red: 0.4, green: 0.6, blue: 1.0) // 淺霓虹藍
    static let flimmerNeonPurple = Color(red: 0.6, green: 0.4, blue: 1.0) // 淺霓虹紫
    static let flimmerNeonOrange = Color(red: 1.0, green: 0.5, blue: 0.2) // 霓虹橙
}

// 2. 定義圖像中的字體大小
struct FlimmerFonts {
    static let titleLarge = Font.system(size: 34, weight: .bold, design: .rounded)
    static let titleMedium = Font.system(size: 24, weight: .bold, design: .rounded)
    static let headline = Font.system(size: 20, weight: .semibold, design: .rounded)
    static let subheadline = Font.system(size: 16, weight: .regular, design: .rounded)
}

// 3. 霓虹燈膠囊形標籤 ViewModifier (模仿 Onboarding 標籤)
struct NeonPillModifier: ViewModifier {
    let neonColor: Color
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .lineLimit(1) // ⭐️ 強制只顯示一行，避免換行撐開高度
            .minimumScaleFactor(0.8) // ⭐️ 如果空間真的不夠，允許字體稍微縮小
            .padding(.horizontal, 20)
            .frame(height: 44) // ⭐️ 使用 Apple 建議的標準觸控高度 44
            .background(neonColor.opacity(0.15))
            .cornerRadius(50)
            .overlay(
                RoundedRectangle(cornerRadius: 50)
                    .stroke(neonColor, lineWidth: 1)
            )
            .shadow(color: neonColor, radius: 10, x: 0, y: 0)
    }
}

// 4. 霓虹燈按鈕 ViewModifier (模仿 "Get Started" 按鈕)
struct NeonButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .padding(.vertical, 15)
            .frame(maxWidth: .infinity)
            .background(Color.flimmerNeonGreen) // 純霓虹綠背景
            .cornerRadius(50)
            .foregroundColor(.black) // 文字改為黑色
            .shadow(color: Color.flimmerNeonGreen, radius: 15, x: 0, y: 0) // 按鈕發光
    }
}

// 5. 儀表板卡片 ViewModifier (模仿任務卡片)
struct FlimmerCardModifier: ViewModifier {
    let neonColor: Color
    func body(content: Content) -> some View {
        content
            .padding(15)
            .background(Color.flimmerDark.opacity(0.8)) // 深色卡片背景
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(neonColor, lineWidth: 1) // 細霓虹邊框
            )
            .shadow(color: neonColor, radius: 8, x: 0, y: 0) // 卡片發光
    }
}

// 方便呼叫的 extension
extension View {
    func neonPill(color: Color) -> some View { self.modifier(NeonPillModifier(neonColor: color)) }
    func neonButton() -> some View { self.modifier(NeonButtonModifier()) }
    func flimmerCard(color: Color) -> some View { self.modifier(FlimmerCardModifier(neonColor: color)) }
}

// 6. 模仿圖像中的 Circular Progress View
struct CircularProgressView: View {
    let progress: Double
    let neonColor: Color
    var body: some View {
        ZStack {
            Circle() // 底色圓環
                .stroke(neonColor.opacity(0.2), lineWidth: 10)
            Circle() // 進度圓環
                .trim(from: 0, to: progress)
                .stroke(neonColor, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(color: neonColor, radius: 10, x: 0, y: 0) // 發光進度
        }
        .frame(width: 80, height: 80)
    }
}
