//
//  ContentView.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            InfoView()
                .tabItem {
                    Label("Info", systemImage: "music.note")
                }
            Text("Hello")
                .tabItem {
                    Label("Hello", systemImage: "swift")
                }
        }
    }
}

#Preview {
    ContentView()
}
