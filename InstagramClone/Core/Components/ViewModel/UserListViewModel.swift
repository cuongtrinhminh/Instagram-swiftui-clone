//
//  UserListViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 8/2/26.
//

import Foundation
import Combine

class UserListViewModel: ObservableObject {
    
    @Published var users = [User]()
    
    init() {
        
    }
    
    func fetchUsers(forConfig config: UserListConfig) async {
        do {
            self.users = try await UserService.fetchUser(forConfig: config)
        } catch {
            return
        }
    }
}
