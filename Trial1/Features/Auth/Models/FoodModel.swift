//
//  FoodHistory.swift
//  Trial1
//
//  Created by Christofer Theodore on 11/03/26.
//

import Foundation
import Observation

@Observable
class FoodModel: Identifiable {
    var id = UUID()
    var image_id: Int = 0
    var name: String = ""
    var total_order: Int = 0
    var notes: String = ""
    var price: Int = 0
    
    init(id: UUID = UUID(), image_id: Int, name: String, total_order: Int, notes: String, price: Int) {
        self.id = id
        self.image_id = image_id
        self.name = name
        self.total_order = total_order
        self.notes = notes
        self.price = price
    }
}
