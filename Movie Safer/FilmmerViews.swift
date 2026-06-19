//
//  FilmmerViews.swift
//  Movie Safer
//
//  Created by 林佳諒 on 2026/6/19.
//

import SwiftUI
import WebKit
import AVKit

// WebView 放在具有霓虹邊框的卡片中
struct WebView: UIViewRepresentable {
    let url: URL
    func makeUIView(context: Context) -> WKWebView { WKWebView() }
    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
}

// FavoriteListView (列表) 套用深色列表項和霓虹發光
struct FavoriteListView: View {
    var body: some View {
        List(mockMovies) { movie in
            HStack(spacing: 15) {
                AsyncImage(url: URL(string: movie.imageURL)) { image in
                    image.resizable().scaledToFill()
                } placeholder: { Color.gray.opacity(0.3) }
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 12)) // ⭐️ 1. 將圖片切成圓角
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(movie.neonColor, lineWidth: 2) // ⭐️ 2. 疊加一個圓角的霓虹框線
                )
                .shadow(color: movie.neonColor, radius: 10)
                
                VStack(alignment: .leading) {
                    Text(movie.title).font(FlimmerFonts.headline)
                    Text("導演：\(movie.director)").font(.subheadline).foregroundColor(.gray)
                }
            }
            .padding(.vertical, 10)
            .listRowBackground(Color.flimmerDark) // 深色列表項背景
        }
        .navigationTitle("我的收藏")
        .background(Color.flimmerDark.ignoresSafeArea())
    }
}

// MovieDetailView 套用細霓虹邊框卡片和發光效果
struct MovieDetailView: View {
    let movie: Movie
    @State private var isDetailAppear = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 電影照片改用圓角與疊加框線
                AsyncImage(url: URL(string: movie.imageURL)) { image in
                    image.resizable().scaledToFit()
                } placeholder: { Color.gray.opacity(0.3) }
                .frame(height: 250)
                .clipShape(RoundedRectangle(cornerRadius: 15)) // ⭐️ 細節頁的圖片也加上圓角
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(movie.neonColor, lineWidth: 3) // ⭐️ 疊加圓角框線
                )
                .shadow(color: movie.neonColor, radius: 15)
                .rotationEffect(.degrees(isDetailAppear ? 360 : 0))
                .padding()
                
                // 電影詳情放在霓虹卡片中
                VStack(alignment: .leading, spacing: 20) {
                    Text(movie.title).font(FlimmerFonts.titleMedium)
                    Text("導演：\(movie.director)").font(FlimmerFonts.headline).foregroundColor(.gray)
                    
                    // 網頁 Link 放在膠囊按鈕中
                    NavigationLink("查看 IMDB 網頁") {
                        WebView(url: URL(string: movie.webURL)!).navigationTitle(movie.title)
                    }
                    .neonPill(color: movie.neonColor)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .flimmerCard(color: movie.neonColor)
                .padding(.horizontal)
            }
        }
        .navigationTitle(movie.title)
        .background(Color.flimmerDark.ignoresSafeArea())
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) { isDetailAppear = true }
        }
    }
}
