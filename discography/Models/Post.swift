//
//  Post.swift
//  discography
//
//  Created by Toha Shilin on 3.02.26.
//
import SwiftUI
import SwiftData

@Model
class Post {
    var title: String
    var songDescription: String
    var imageName: String
    var views: Int = 0
    
    init(title: String = "", songDescription: String = "", imageName: String = "person.crop.circle") {
        self.title = title
        self.songDescription = songDescription
        self.imageName = imageName
    }
}
