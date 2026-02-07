//
//  CommentViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 7/2/26.
//

import Foundation
import Combine
import Firebase
import FirebaseAuth

class CommentViewModel: ObservableObject {
    
    @Published var comments: [Comment] = []
    private let service: CommentService
    private let post: Post
    
    init( post: Post) {
        self.post = post
        self.service = CommentService(postId: post.id)
        Task { try await fetchComments() }
    }
    
    func uploadComment(commentText: String) async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let comment = Comment(
            postOwnerUid: post.ownerUid,
            commentText: commentText,
            postId: post.id,
            timestamp: Timestamp(),
            commentOwnerUid: uid
        )
        try await service.uploadComment(comment)
        self.comments.insert(comment, at: 0)
        self.comments[0].user = UserService.shared.currentUser
    }
    
    func fetchComments() async throws {
        self.comments = try await service.fetchComments()
        try await fetchUserDataForComments()
    }
    
    private func fetchUserDataForComments() async throws {
        for i in 0 ..< comments.count {
            let comment = comments[i]
            let user = try await UserService.fetchUser(withUID: comment.commentOwnerUid)
            comments[i].user = user
        }
    }
}

    
    
