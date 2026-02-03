//
//  Post.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//
import SwiftUI

struct Post {
    var title: String
    var description: String
    var image: Image
    
    static func getPostsList() -> [Post] {
        return [
            Post(
                title: "Golden",
                description: "\"Golden\" is a song by English singer-songwriter Harry Styles from his second studio album, Fine Line (2019). The song was written by Styles alongside Mitch Rowland, Tyler Johnson and Kid Harpoon.",
                image: Image("SongGolden")
            ),
            Post(
                title: "Watermelon Sugar",
                description: "Styles wrote the song with Mitch Rowland and the song's producers, Tyler Johnson and Kid Harpoon. The track was inspired by the novel *In Watermelon Sugar* by Richard Brautigan.",
                image: Image("SongWatermelonSugar")
            ),
            Post(
                title: "Adore You",
                description: "\"Adore You\" is a song from the album *Fine Line* (2019). It blends pop and funk elements and became one of Styles’ most successful singles.",
                image: Image("SongAdoreYou")
            ),
            Post(
                title: "As It Was",
                description: "\"As It Was\" is the lead single from Harry Styles’ third studio album *Harry’s House* (2022). The song has a synth-pop sound with a nostalgic feel.",
                image: Image("SongAsItWas")
            ),
            Post(
                title: "Sign of the Times",
                description: "\"Sign of the Times\" is the debut solo single by Harry Styles from his self-titled album (2017). The song is a piano-driven soft rock ballad.",
                image: Image("SongSignOfTheTimes")
            )
        ]
    }
}
