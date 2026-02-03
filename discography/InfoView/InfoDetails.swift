//
//  InfoDetails.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//

import SwiftUI

struct InfoDetails: View {
    var post: Post = Post.getPostsList()[2]
    
    var body: some View {
        ScrollView {
            post.image
                .resizable()
                .frame(width: 400, height: 400)
                .padding()
            
            Text(post.description)
                .padding()
        }
    }
}

#Preview {
    InfoDetails()
}
