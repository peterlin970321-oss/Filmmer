//
//  ContentView.swift
//  Movie Safer
//
//  Created by 林佳諒 on 2026/6/19.
//

import SwiftUI

struct ContentView: View {
    @State private var selection = 0
    
    var body: some View {
        TabView(selection: $selection) {
            
            Tab("首頁", systemImage: "house", value: 0) {
                NavigationStack {
                    HomeView()
                        .navigationDestination(for: Movie.self) { movie in
                            MovieDetailView(movie: movie)
                        }
                }
                // ⭐️ 將背景設定移到 NavigationStack 上
                .background(Color.flimmerDark.ignoresSafeArea())
            }
            
            Tab("收藏", systemImage: "star.fill", value: 1) {
                NavigationStack {
                    FavoriteListView()
                }
                // ⭐️ 同樣將背景設定移到這裡
                .background(Color.flimmerDark.ignoresSafeArea())
            }
        }
        // 強制整個 App 包含 Tab Bar 都套用深色模式，讓霓虹效果更突出
        .preferredColorScheme(.dark)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
