//
//  User.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 30/1/26.
//

import Foundation

struct User: Identifiable, Codable, Hashable {
    
    let id: String
    
    var username: String
    var profileImageUrl: String?
    var fullName: String?
    var bio: String?
    let email: String
    
}

extension User {
    static var MOCK_USER: [User] = [
        .init(id: NSUUID().uuidString, username: "Batman", profileImageUrl: "batman", fullName: "cuong trinh1", bio: "Really test bio",	email: "batman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "venom", profileImageUrl: "batman", fullName: "cuong trinh2", bio: "Really test bio",    email: "venom@gmail.com"),
        .init(id: NSUUID().uuidString, username: "antman", profileImageUrl: "batman", fullName: "cuong trinh3", bio: "Really test bio",    email: "antman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "blackman", profileImageUrl: "batman", fullName: "cuong trinh4", bio: "Really test bio",    email: "blackman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "testman", profileImageUrl: "batman", fullName: "cuong trinh5", bio: "Really test bio",    email: "testman@gmail.com"),
        .init(id: NSUUID().uuidString, username: "batman02", profileImageUrl: "batman", fullName: "cuong trinh", bio: "Really test bio",    email: "batman02@gmail.com"),
    ]
}
