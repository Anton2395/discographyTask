//
//  SongLine.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//
import SwiftUI

struct SongLine: View {
    var post: Post = Post.getPostsList()[3]
    
    var body: some View {
        HStack {
            post.image
                .resizable()
                .cornerRadius(12)
                .frame(width: 100, height: 100)
            Text(post.title)
                .font(.headline)
            Spacer()
        }
        .padding(10)
        
    }
}

#Preview {
    SongLine()
}
