//
//  LoginViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 2/2/26.
//

import Foundation
import Combine

class LoginViewModel: ObservableObject {
    
    @Published var email  = ""
    @Published var password: String = ""
    
    
    func signIn() async throws {
         try? await AuthService.shared.login(withEmail: email, password: password)
    }
    
}
