//
//  RegistrationViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 1/2/26.
//

import Foundation
import SwiftUI
import Combine

class RegistrationViewModel: ObservableObject {
    @Published var username = ""
    @Published var email = ""
    @Published var password = ""
    
    func createUser() async throws {
        try await AuthService.shared
            .createUser(
                email: email,
                password: password,
                username: username
            )
        username = ""
        email = ""
        password = ""
    }
}
