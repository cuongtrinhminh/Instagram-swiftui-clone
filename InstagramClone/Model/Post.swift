//
//  Post.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 30/1/26.
//

import Foundation
		

struct Post: Identifiable, Hashable, Codable {
    let id: String
    let ownerUid: String
    let caption: String
    var likes: Int
    let imageUrl: String
    let timestamp: Date
    var user: User?
}

extension Post {
    
    static var MOCK_POSTS : [Post] = [
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 1",
            likes: 12,
            imageUrl: "batman",
            timestamp: Date(),
            user: User.MOCK_USER[2]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 2",
            likes: 12,
            imageUrl: "batman",
            timestamp: Date(),
            user: User.MOCK_USER[1]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 3",
            likes: 12,
            imageUrl: "batman",
            timestamp: Date(),
            user: User.MOCK_USER[0]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 5",
            likes: 12,
            imageUrl: "batman",
            timestamp: Date(),
            user: User.MOCK_USER[2]
        ),
    ]
    
}
