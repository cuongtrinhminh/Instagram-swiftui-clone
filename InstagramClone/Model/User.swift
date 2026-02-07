//
//  User.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 30/1/26.
//

import Foundation
import Firebase
import FirebaseAuth

struct User: Identifiable, Codable, Hashable {
    
    let id: String
    
    var username: String
    var profileImageUrl: String?
    var fullName: String?
    var bio: String?
    let email: String
    
    var isFollowed: Bool? = false
    
    var stats: UserStat?
    
    var isCurrentUser: Bool {
        guard let currentUid = Auth.auth().currentUser?.uid else { return false }
        return currentUid == id
    }
    
}

struct UserStat: Codable, Hashable {
    
    var postsCount: Int
    var followingCount: Int
    var followersCount: Int
    
}

extension User {
    static var MOCK_USER: [User] = [
        .init(id: NSUUID().uuidString, username: "Batman", profileImageUrl: nil, fullName: "cuong trinh1", bio: "Really test bio",	email: "batman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "venom", profileImageUrl: nil, fullName: "cuong trinh2", bio: "Really test bio",    email: "venom@gmail.com"),
        .init(id: NSUUID().uuidString, username: "antman", profileImageUrl: nil, fullName: "cuong trinh3", bio: "Really test bio",    email: "antman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "blackman", profileImageUrl: nil, fullName: "cuong trinh4", bio: "Really test bio",    email: "blackman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "testman", profileImageUrl: nil, fullName: "cuong trinh5", bio: "Really test bio",    email: "testman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "batman02", profileImageUrl: nil, fullName: "cuong trinh", bio: "Really test bio",    email: "batman02@gmail.com"),
    ]
}
