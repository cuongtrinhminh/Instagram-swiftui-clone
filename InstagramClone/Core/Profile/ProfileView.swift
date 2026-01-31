//
//  ProfileView.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 29/1/26.
//

import SwiftUI

struct ProfileView: View {
    
    let user: User
    
    var posts : [Post] {
        return Post.MOCK_POSTS.filter { $0.user?.username == user.username
        }
    }
    
    var body: some View {
            ScrollView {
                // Header
                ProfileHeaderView(user: user)
                    // post grid view
                    PostGridView(posts: posts)
                        
            
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
}

#Preview {
    ProfileView(user: User.MOCK_USER.first!)
}
