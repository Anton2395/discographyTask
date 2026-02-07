//
//  InfoDetails.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//

import SwiftData
import SwiftUI

struct InfoDetails: View {
    @Bindable var post: Post
    
    var body: some View {
        ScrollView {
            Image(post.imageName)
                .resizable()
                .frame(width: 400, height: 400)
                .padding()
            
            Text(post.songDescription)
                .padding()
//            Text(String(post.viewe))
//                .padding()
        }
        .onAppear {
            post.views += 1
        }
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Post.self, configurations: config)
        
        let example = Post(title: "test", songDescription: "test2", imageName: "SongSignOfTheTimes")
        return InfoDetails(post: example)
            .modelContainer(container)
    } catch {
        fatalError("samething wrong")
    }
}
