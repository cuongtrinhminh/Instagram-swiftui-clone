//
//  DeveloperPreivew.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 7/2/26.
//

import SwiftUI
import Firebase

extension PreviewProvider {
    
    static var dev: DeveloperPreview {
        return DeveloperPreview.shared
    }
    
}
 
class DeveloperPreview {
    
    static let shared = DeveloperPreview()
    
    let comment = Comment(
        postOwnerUid: "xwmNVEA7U8gBit6ezQ3Anncxmdt2",
        commentText: "Test",
        postId: "VoMQBDUuFbQ939FvMRbE",
        timestamp: Timestamp(),
        commentOwnerUid: "xwmNVEA7U8gBit6ezQ3Anncxmdt2"
    )
    
}
