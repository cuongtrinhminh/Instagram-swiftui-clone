//
//  UserListConfig.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 7/2/26.
//

import Foundation

enum UserListConfig: Hashable {
    case followers(uid: String)
    case folling(uid: String)
    case likes(postId: String)
    case explore
    
    var navigationTitle: String {
        switch self {
        case .followers:
            return "Followers"
        case .folling:
            return "Folling"
        case .likes:
            return "Likes"
        case .explore:
            return "Explore"
        }
    }
    
}
