//
//  Item.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    var title: String
    
    init(timestamp: Date, title: String) {
        self.timestamp = timestamp
        self.title = title 
    }
}
