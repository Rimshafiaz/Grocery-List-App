//
//  grocerylistModel.swift
//  GroceryList
//
//  Created by Rimsha on 08/01/2026.
//

import Foundation
import SwiftData
@Model
class GroceryItem: Identifiable {
    var title: String
    var quantity: Float?
    var unit: String?
    var isCompleted: Bool

    init(title: String, isCompleted: Bool = false, quantity: Float? = nil, unit: String? = nil) {
        self.title = title
        self.isCompleted = isCompleted
        if let actualValue = quantity, actualValue != 0.0 {
            self.quantity = actualValue
        }
        self.unit = unit
    }
}
