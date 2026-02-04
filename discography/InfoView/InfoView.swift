//
//  InfoView.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//

import SwiftUI

struct  InfoView: View {
    
    var postList: [Post] = Post.getPostsList()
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
        
    }
}

#Preview {
    @Previewable @State var titleOn = true
    return InfoView(titleOn: $titleOn)
}
