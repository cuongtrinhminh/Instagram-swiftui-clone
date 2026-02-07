//
//  CommentService.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 7/2/26.
//

import Foundation
import Firebase
import FirebaseFirestore

struct CommentService {
    
    let postId: String
    
    init(postId: String) {
        self.postId = postId
    }
    
    func uploadComment(_ comment: Comment) async throws {
        guard let commentData = try? Firestore.Encoder().encode(comment) else {
            return
        }
        
        try await Firestore
            .firestore()
            .collection("posts")
            .document(postId)
            .collection("post-comments")
            .addDocument(data: commentData)
    }
    
    func fetchComments() async throws -> [Comment] {
        let snapshot =  try await Firestore
                .firestore()
                .collection("posts")
                .document(postId)
                .collection("post-comments")
                .order(by: "timestamp", descending: true)
                .getDocuments()
        
        return snapshot.documents.compactMap { try? $0.data(as: Comment.self) }
    }
}
