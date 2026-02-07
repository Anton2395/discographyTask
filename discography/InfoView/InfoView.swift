//
//  InfoView.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//

import SwiftData
import SwiftUI

struct  InfoView: View {
    
    @Environment(\.modelContext) private var context
    @Query var postList: [Post]
    @Binding var titleOn: Bool
    
    var body: some View {
        NavigationView {
            List(postList, id: \.title) { post in
                NavigationLink {
                    InfoDetails(post: post)
                        .navigationTitle(post.title)
                } label: {
                    SongLine(post: post)
                }
                
            }
            .navigationTitle(titleOn ? "Harry Styles" : "")
        }
        .onAppear {
            baseSetup()
        }
        
    }
    
    func baseSetup() {
        guard postList.isEmpty else { return }
        let basePosts = [
            Post(
                title: "Golden",
                songDescription: "\"Golden\" is a song by English singer-songwriter Harry Styles from his second studio album, Fine Line (2019). The song was written by Styles alongside Mitch Rowland, Tyler Johnson and Kid Harpoon.",
                imageName: "SongGolden"
            ),
            Post(
                title: "Watermelon Sugar",
                songDescription: "Styles wrote the song with Mitch Rowland and the song's producers, Tyler Johnson and Kid Harpoon. The track was inspired by the novel *In Watermelon Sugar* by Richard Brautigan.",
                imageName: "SongWatermelonSugar"
            ),
            Post(
                title: "Adore You",
                songDescription: "\"Adore You\" is a song from the album *Fine Line* (2019). It blends pop and funk elements and became one of Styles’ most successful singles.",
                imageName: "SongAdoreYou"
            ),
            Post(
                title: "As It Was",
                songDescription: "\"As It Was\" is the lead single from Harry Styles’ third studio album *Harry’s House* (2022). The song has a synth-pop sound with a nostalgic feel.",
                imageName: "SongAsItWas"
            ),
            Post(
                title: "Sign of the Times",
                songDescription: "\"Sign of the Times\" is the debut solo single by Harry Styles from his self-titled album (2017). The song is a piano-driven soft rock ballad.",
                imageName: "SongSignOfTheTimes"
            )
        ]
        basePosts.forEach { post in
            context.insert(post)
        }
    }
}

#Preview {
    @Previewable @State var titleOn = true
    return InfoView(titleOn: $titleOn)
}
