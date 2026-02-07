//
//  FeedViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 4/2/26.
//

import Foundation
import Combine
import FirebaseFirestore

class FeedViewModel: ObservableObject {
    
    @Published var posts: [Post] = [Post]()
    
    init() {
        Task { try await fetchPosts() }
    }
    
    func fetchPosts() async throws {
        self.posts = try await PostService.fetchFeedPosts()
    }
    
}  
