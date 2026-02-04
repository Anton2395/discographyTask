//
//  SettingsView.swift
//  discography
//
//  Created by Toha Shilin on 4.02.26.
//

import SwiftUI

struct SettingsView: View {
    
    @Environment(\.colorScheme) var colorScheme
    
    @Binding var titleOn: Bool
    
    @AppStorage("lineHight") private var height = 100.0
    
    var body: some View {
        Form {
            Section(header: Text("Theme")) {
                Text(colorScheme == .dark ? "Dark Theme enabled" : "Light Theme enabled")
            }
            Section(header: Text("Title")) {
                Toggle(isOn: $titleOn) {
                    Text("Navigation title")
                }
                titleOn ? Text("Navigation title enabled") : nil
            }
            Section(header: Text("Row")) {
                Slider(
                    value: $height,
                    in: 50...150
                )
            }
            Section(header: Text("preview")) {
                SongLine(
                    post: Post(
                        title: "Title",
                        description: "",
                        image: Image(systemName: "person.crop.circle")
                    )
                )
            }
        }
    }
}

#Preview {
    @Previewable @State var titleOn = true
    return SettingsView(titleOn: $titleOn)
}
