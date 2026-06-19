//
//  Movie.swift
//  Movie Safer
//
//  Created by 林佳諒 on 2026/6/19.
//

import Foundation
import SwiftUI

struct Movie: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let director: String
    let imageURL: String
    let trailerURL: String
    let webURL: String
    let neonColor: Color // ⭐️ 為每部電影分配一個霓虹燈顏色
}

let mockMovies = [
    Movie(title: "沙丘 2", director: "丹尼·維勒納夫", imageURL: "https://image.tmdb.org/t/p/w500/8b8R8l88Qje9dn9OE111V001NVm.jpg", trailerURL: "https://www.apple.com/105/media/us/movies/2023/8/20/dune-part-two/dune-part-two-trailer.mp4", webURL: "https://www.imdb.com/title/tt15239678/", neonColor: .flimmerNeonGreen),
    Movie(title: "奧本海默", director: "克里斯多福·諾蘭", imageURL: "https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg", trailerURL: "", webURL: "https://www.imdb.com/title/tt15398776/", neonColor: .flimmerNeonBlue),
    Movie(title: "可憐的東西", director: "尤格·藍西莫", imageURL: "https://image.tmdb.org/t/p/w500/kCGlIMHnOm8JPXq3rXM6c5wMxcT.jpg", trailerURL: "", webURL: "https://www.imdb.com/title/tt14230458/", neonColor: .flimmerNeonPurple),
    Movie(title: "星際效應", director: "克里斯多福·諾蘭", imageURL: "https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg", trailerURL: "", webURL: "https://www.imdb.com/title/tt0816692/", neonColor: .flimmerNeonOrange)
]
