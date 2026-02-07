//
//  UserService.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 2/2/26.
//

import Foundation
import Firebase
import FirebaseFirestore
import Combine
import FirebaseAuth

class UserService {
    
    @Published var currentUser: User?
    
    static let shared = UserService()
    
    @MainActor
    func fetchCurrentUser() async throws {
        guard let uid = Auth.auth().currentUser?.uid else {
            return
        }
        self.currentUser = try? await Firestore
            .firestore()
            .collection("users")
            .document(uid).getDocument(as: User.self)
    }
    
    static func fetchAllUser() async throws -> [User] {
        let snapshot = try await FirebaseConstant.UsersCollection.getDocuments()
        return snapshot.documents.compactMap({ try? $0.data(as: User.self) })
    }
    
    static func fetchUser(withUID uid: String) async throws -> User {
        let snapshot = try await FirebaseConstant.UsersCollection.document(uid).getDocument()
        return try snapshot.data(as: User.self)
    }
    
    static func fetchUser(forConfig config: UserListConfig) async throws -> [User] {
        switch config {
        case .followers(uid: let uid):
            return try await fetchFollowers(uid: uid)
        case .folling(uid: let uid):
            return try await fetchFollowing(uid: uid)
        case .likes(postId: let postId):
            return try await fetchPostLikesUser(postId: postId)
        case .explore:
            return try await fetchAllUser()
        }
    }
    
    private static func fetchFollowers(uid: String) async throws -> [User] {
        let snapshot = try await FirebaseConstant
            .FollowerCollection
            .document(uid)
            .collection("user-followers")
            .getDocuments()
        
        return try await fetchUsers(snapshot)
    }
    
    private static func fetchFollowing(uid: String) async throws -> [User] {
        let snapshot = try await FirebaseConstant
            .FollowingCollection
            .document(uid)
            .collection("user-following")
            .getDocuments()
        
        return try await fetchUsers(snapshot)
    }
    
    private static func fetchPostLikesUser(postId: String) async throws -> [User] {
        let snapshot = try await FirebaseConstant
            .PostsCollection
            .document(postId)
            .collection("post-likes")
            .getDocuments()
        
        return try await fetchUsers(snapshot)
    }
    
    private static func fetchUsers(_ snapshot: QuerySnapshot) async throws -> [User] {
        var users = [User]()
        
        for doc in snapshot.documents {
            let uid = doc.documentID
            users.append(try await fetchUser(withUID: uid))
        }
        
        return users
    }
}

// MARK: - Following
extension UserService {
    
    static func follow(uid: String) async throws {
        
        guard let currentUID = Auth.auth().currentUser?.uid else {
            return
        }
        
        async let _ = try await FirebaseConstant
            .FollowingCollection
            .document(currentUID)
            .collection("user-following")
            .document(uid)
            .setData([:])
        
        async let _ = try await FirebaseConstant
            .FollowerCollection
            .document(uid)
            .collection("user-followers")
            .document(currentUID)
            .setData([:])
    }
    
    static func unfollow(uid: String) async throws {
        guard let currentUID = Auth.auth().currentUser?.uid else {
            return
        }
        
        async let _ = try await FirebaseConstant
            .FollowingCollection
            .document(currentUID)
            .collection("user-following")
            .document(uid)
            .delete()
        
        async let _ = try await FirebaseConstant
            .FollowerCollection
            .document(uid)
            .collection("user-followers")
            .document(currentUID)
            .delete()
    }
    
    static func checkIfUserIsFollowed(uid: String) async throws -> Bool {
        guard let currentUID = Auth.auth().currentUser?.uid else {
            return false
        }
        
        let snapshot = try await FirebaseConstant
            .FollowingCollection
            .document(currentUID)
            .collection("user-following")
            .document(uid)
            .getDocument()
            
        return snapshot.exists
    }
    
}

// MARK - User Stats
extension UserService {
    
    static func fetchUserStats(uid: String) async throws -> UserStat {
        
        async let followingCount = FirebaseConstant
            .FollowingCollection
            .document(uid)
            .collection("user-following")
            .getDocuments()
            .count
                
        async let followersCount =  FirebaseConstant
            .FollowerCollection
            .document(uid)
            .collection("user-followers")
            .getDocuments()
            .count
        
        async let postCount = FirebaseConstant
            .PostsCollection
            .whereField("ownerUid", isEqualTo: uid)
            .getDocuments()
            .count
                
        return try await UserStat(postsCount: postCount, followingCount: followingCount, followersCount: followersCount)
    }
    
}
