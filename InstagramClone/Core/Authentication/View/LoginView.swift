//
//  LoginView.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 29/1/26.
//

import SwiftUI

struct LoginView: View {
        
    @StateObject private var viewModel = LoginViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                
                Image("intagram-logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 220, height: 220)
                
                // text field
                VStack {
                    
                    TextField("Enter ur email", text: $viewModel.email)
                        .autocapitalization(.none)
                        .modifier(IGTextFieldModifier())

                    
                    SecureField("Enter ur email", text: $viewModel.password)
                        .modifier(IGTextFieldModifier())
                    
                    Button{
                        print("forgot pwd")
                    } label: {
                        Text("Forgot password?")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .padding(.top)
                            .padding(.trailing, 28)
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    
                    Button{
                        Task {
                            try await viewModel.signIn()
                        }
                    } label: {
                        Text("LOGIN")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .frame(width: 360, height: 44)
                            .background(Color(.systemBlue))
                            .cornerRadius(10)
                            .foregroundStyle(.white)
                    }
                    .padding(.vertical)
                    
                    HStack {
                        Rectangle()
                            .frame(width: 150, height: 0.5)
                        Text("OR")
                            .font(.footnote)
                            .frame(width: 20, height: 20)

                        Rectangle()
                            .frame(width: 150, height: 0.5)
                    }
                    .foregroundStyle(.gray)
                    
                    HStack {
                        Image("Facebook_Logo")
                            .resizable()
                            .frame(width: 20, height: 20)
                        
                        Text("Continue with facebook")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .foregroundColor(Color(.systemBlue))
                    }
                    
                    Spacer()
                    	
                    Divider()
                    
                    NavigationLink{
                        AddEmailView()
                            .navigationBarBackButtonHidden(true)
                    } label: {
                        HStack(spacing: 8) {
                            Text("Don't have an account?")
                            Text("Sign up")
                                .fontWeight(.semibold)
                        }
                        .font(.footnote)
                        .padding(.vertical, 16)
                    }
                }
                
            }
        }
    }
}

#Preview {
    LoginView()
}
