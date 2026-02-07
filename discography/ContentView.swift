//
//  ContentView.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//

import SwiftUI

struct ContentView: View {
    
    @AppStorage("titleOn") private var titleOn: Bool = true
    @AppStorage("lineHight") private var lineHight = 100.0
    var body: some View {
        TabView {
            InfoView(titleOn: $titleOn)
                .tabItem {
                    Label("Info", systemImage: "music.note")
                }
            StatisticsView()
                .tabItem {
                    Label("Statistics", systemImage: "waveform.path.ecg.text")
                }
            SettingsView(titleOn: $titleOn)
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
