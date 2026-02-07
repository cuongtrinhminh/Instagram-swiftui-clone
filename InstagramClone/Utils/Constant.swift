//
//  Constant.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 7/2/26.
//

import Foundation
import Firebase
import FirebaseFirestore

struct FirebaseConstant {
    static let Root = Firestore.firestore()
    
    static let UsersCollection = Root.collection("users")
    
    static let PostsCollection = Root.collection("posts")
    
    static let FollowingCollection = Root.collection("following")
    static let FollowerCollection = Root.collection("follwers")
}
