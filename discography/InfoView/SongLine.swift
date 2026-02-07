//
//  SongLine.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//
import SwiftUI
import SwiftData

struct SongLine: View {
    @Bindable var post: Post
    
    @AppStorage("lineHight") private var height = 100.0
    
    var body: some View {
        HStack {
            Image(post.imageName)
                .resizable()
                .cornerRadius(12)
                .frame(width: height, height: height)
            Text(post.title)
                .font(.headline)
            Spacer()
        }
        .padding(10)
        
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Post.self, configurations: config)
        
        let example = Post(title: "test", songDescription: "test2", imageName: "SongSignOfTheTimes")
        return SongLine(post: example)
            .modelContainer(container)
    } catch {
        fatalError("samething wrong")
    }
    
}
