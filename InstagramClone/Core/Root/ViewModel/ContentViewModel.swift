//
//  ContentViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 31/1/26.
//

import Foundation
import FirebaseAuth
import Combine

class ContentViewModel: ObservableObject {
    
    private let service = AuthService.shared
    private var cancellables = Set<AnyCancellable>()
    
    @Published var userSession: FirebaseAuth.User?
    @Published var currentUser: User?
    
    init() {
        setupSubscribers()
    }
    
    func setupSubscribers() {
        service.$userSession.sink { [weak self] userSession in
            guard let self = self else { return }
            self.userSession = userSession
        }
        .store(in: &cancellables)
        
        UserService.shared.$currentUser.sink { [weak self] currentUser in
            guard let self = self else { return }
            self.currentUser = currentUser
        }
        .store(in: &cancellables)
    }
    
}
