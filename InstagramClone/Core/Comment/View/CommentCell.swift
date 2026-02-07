//
//  CommentCell.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 7/2/26.
//

import SwiftUI

struct CommentCell: View {
    
    private var user: User? {
        return comment.user
    }
    
    let comment : Comment
    
    init(comment: Comment) {
        self.comment = comment
    }
    
    var body: some View {
        HStack {
            CircularProfileImageView(user: user, size: .xSmall)
            
            VStack(alignment: .leading, spacing: 4) {
                
                HStack(spacing: 2) {
                    Text(user?.username ?? "")
                        .fontWeight(.semibold)
                    
                    Text(comment.timestamp.timestampString())
                        .foregroundColor(.gray)
                }
                
                Text(comment.commentText)
            }
            .font(.caption)
            
            Spacer()
        }
        .padding(.horizontal)
    }
}

#Preview {
    CommentCell(comment: DeveloperPreview.shared.comment)
}
