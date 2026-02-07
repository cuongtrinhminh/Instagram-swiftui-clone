//
//  Comment.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 7/2/26.
//

import Foundation
import FirebaseFirestore

struct Comment: Codable, Identifiable {
    
    @DocumentID var commentId: String?
    let postOwnerUid: String
    let commentText: String
    let postId: String
    let timestamp: Timestamp
    let commentOwnerUid: String
    var user: User?

    var id: String {
        return commentId ?? NSUUID().uuidString
    }

}

extension Comment {
    
    static var MOCK_COMMENTS : [Comment] = [
        Comment(
            postOwnerUid: "xwmNVEA7U8gBit6ezQ3Anncxmdt2",
            commentText: "Test",
            postId: "VoMQBDUuFbQ939FvMRbE",
            timestamp: Timestamp(),
            commentOwnerUid: "xwmNVEA7U8gBit6ezQ3Anncxmdt2"
        )
    ]
    
}
