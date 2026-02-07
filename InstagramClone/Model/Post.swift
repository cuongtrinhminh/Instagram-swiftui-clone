//
//  Post.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 30/1/26.
//

import Foundation
import Firebase

struct Post: Identifiable, Hashable, Codable {
    let id: String
    let ownerUid: String
    let caption: String
    var likes: Int
    let imageUrl: String
    let timestamp: Timestamp
    var user: User?
    
    var didLike: Bool? = false
}

extension Post {
    static let MOCK_IMAGE_URL =
    "https://firebasestorage.googleapis.com:443/v0/b/instagram-swift-ui-8da85.firebasestorage.app/o/profile_image%2FD56A9435-4F29-4DCE-9154-55BE1AE96179?alt=media&token=a21533ef-f1ff-4bf8-9c3d-aa90da4affd9"
    
    static var MOCK_POSTS : [Post] = [
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 1",
            likes: 12,
            imageUrl: MOCK_IMAGE_URL,
            timestamp: Timestamp(),
            user: User.MOCK_USER[2]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 2",
            likes: 12,
            imageUrl: "batman",
            timestamp: Timestamp(),
            user: User.MOCK_USER[1]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 3",
            likes: 12,
            imageUrl: "batman",
            timestamp: Timestamp(),
            user: User.MOCK_USER[0]
        ),
        .init(
            id: NSUUID().uuidString,
            ownerUid: NSUUID().uuidString,
            caption: "Forever 5",
            likes: 12,
            imageUrl: "batman",
            timestamp: Timestamp(),
            user: User.MOCK_USER[2]
        ),
    ]
    
}
