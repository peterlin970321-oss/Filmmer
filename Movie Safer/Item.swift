//
//  Item.swift
//  Movie Safer
//
//  Created by 林佳諒 on 2026/6/19.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
