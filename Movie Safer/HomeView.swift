//
//  HomeView.swift
//  Movie Safer
//
//  Created by 林佳諒 on 2026/6/19.
//

import SwiftUI

struct HomeView: View {
    @State private var isOnboarding = true
    @State private var onboardingPillsAppear = Array(repeating: false, count: mockMovies.count)
    
    var body: some View {
        Group {
            if isOnboarding {
                OnboardingView(isOnboarding: $isOnboarding, onboardingPillsAppear: $onboardingPillsAppear)
            } else {
                DashboardView()
            }
        }
        .background(Color.flimmerDark.ignoresSafeArea())
    }
}

// ⭐️ 模仿圖像中的 OnboardingView (左側屏幕)
struct OnboardingView: View {
    @Binding var isOnboarding: Bool
    @Binding var onboardingPillsAppear: [Bool]
    
    var body: some View {
        VStack(spacing: 30) {
            // 1. Onboarding Pills (膠囊形標籤) 帶有水平滑動與 transition 動畫
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(0..<mockMovies.count, id: \.self) { index in
                        if onboardingPillsAppear[index] {
                            Text(mockMovies[index].title)
                                .neonPill(color: mockMovies[index].neonColor)
                                .transition(.move(edge: .bottom).combined(with: .opacity)) // 過渡動畫
                        }
                    }
                }
                .padding(.horizontal, 20) // 讓滑動時左右有一點留白，不會緊貼螢幕邊緣
            }
            .padding(.top, 100)
            
            Spacer()
            
            // 2. 引導標題 (模仿圖像標題)
            VStack(alignment: .leading, spacing: 15) {
                Text("最 productivity \n與 Tasker app")
                    .font(FlimmerFonts.titleLarge)
                    .foregroundColor(.white)
                
                Text("introducing our innovative solution for streamlining your workflow.")
                    .font(FlimmerFonts.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal)
            
            Spacer()
            
            // 3. Get Started 按鈕 (模仿圖像按鈕)
            Button(action: { isOnboarding = false }) {
                Text("Get Started")
                    .neonButton()
            }
            .padding(.horizontal, 30)
            .padding(.bottom, 50)
            
            HStack(spacing: 5) {
                Text("Haven't an Account?")
                Text("Sign Up").foregroundColor(Color.flimmerNeonGreen)
            }
            .font(.caption)
            .foregroundColor(.gray)
        }
        .onAppear {
            // 逐個出現的 Onboarding Pills 動畫 (delay 漸進)
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.2)) { onboardingPillsAppear[0] = true }
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.4)) { onboardingPillsAppear[1] = true }
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.6)) { onboardingPillsAppear[2] = true }
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.8)) { onboardingPillsAppear[3] = true }
        }
    }
}

// ⭐️ 模仿圖像中的 DashboardView (中間屏幕)
struct DashboardView: View {
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    @State private var cardsAppear = Array(repeating: false, count: mockMovies.count)
    
    var body: some View {
        ScrollView {
            // 1. 頂部歡迎信息
            HStack {
                VStack(alignment: .leading) {
                    Text("你好！丹尼。")
                        .font(FlimmerFonts.subheadline)
                        .foregroundColor(.gray)
                    Text("3 days streak!")
                        .font(FlimmerFonts.headline)
                        .foregroundColor(.white)
                }
                Spacer()
                Image(systemName: "bell.fill").font(.title).foregroundColor(.gray)
            }
            .padding()
            
            // 2. 進度圖表和任務計數 (模仿 45% 圖表)
            HStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("你還有 7 個\n電影任務").font(FlimmerFonts.titleMedium)
                    Text("you're doing great").font(.subheadline).foregroundColor(.gray)
                }
                Spacer()
                CircularProgressView(progress: 0.45, neonColor: Color.flimmerNeonGreen) // 45% 進度
            }
            .padding()
            
            // 3. 儀表板卡片 (模仿四個彩色卡片)
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(0..<mockMovies.count) { index in
                    if cardsAppear[index] {
                        NavigationLink(value: mockMovies[index]) {
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("Today")
                                            .font(.caption).foregroundColor(.gray)
                                        Text("12:00").font(.headline)
                                    }
                                    Spacer()
                                    CircularProgressView(progress: index == 0 ? 0.3 : 0.8, neonColor: mockMovies[index].neonColor) // 模仿卡片進度圖表
                                        .frame(width: 10, height: 10)
                                }
                                Text(mockMovies[index].title)
                                    .font(FlimmerFonts.headline).foregroundColor(.white)
                                Text("導演：\(mockMovies[index].director)").font(.caption).foregroundColor(.gray)
                            }
                            .flimmerCard(color: mockMovies[index].neonColor) // ⭐️ 套用霓虹邊框發光卡片
                            .transition(.scale.combined(with: .opacity)) // 卡片出現 transition 動畫
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("我的電影誌")
        .background(Color.flimmerDark.ignoresSafeArea())
        .onAppear {
            // 卡片 spring 出現動畫
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.1)) { cardsAppear[0] = true }
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.2)) { cardsAppear[1] = true }
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.3)) { cardsAppear[2] = true }
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.4)) { cardsAppear[3] = true }
        }
    }
}
