//
//  ViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 3/2/26.
//

import Foundation
import Combine

class SearchViewModel: ObservableObject {
    
    @Published var users = [User]()
    
    init() {
        Task { try await fetchAllUsers() }
    }
    
    func fetchAllUsers() async throws {
        self.users = try await UserService.fetchAllUser()
    }
    
}
