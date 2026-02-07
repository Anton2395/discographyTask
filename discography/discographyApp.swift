//
//  discographyApp.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//

import SwiftData
import SwiftUI

@main
struct discographyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Post.self)
    }
}
