//
//  GroceryListApp.swift
//  GroceryList
//
//  Created by Rimsha on 08/01/2026.
//

import SwiftUI
import SwiftData

@main
struct GroceryListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: GroceryItem.self)
        }
    }
}
