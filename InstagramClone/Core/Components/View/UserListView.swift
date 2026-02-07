//
//  UserListView.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 8/2/26.
//

import SwiftUI

struct UserListView: View {
    
    @StateObject var viewModel = UserListViewModel()
    @State private var searchText = ""
    private let config : UserListConfig
    
    init(config: UserListConfig) {
        self.config = config
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.users) { user in
                    NavigationLink(value: user) {
                        HStack {
                            CircularProfileImageView(user: user, size: .small)
                              
                            VStack(alignment: .leading) {
                                Text(user.username)
                                    .fontWeight(.semibold)
                                
                                if let fullName = user.fullName {
                                    Text(fullName)
                                }
                            }
                            .font(.footnote)
                            Spacer()
                        }
                        .foregroundColor(.black)
                        .padding(.horizontal)
                    }
                }
            }
            .searchable(text: $searchText, prompt: "Search ...")
        }
        .task {
             await viewModel.fetchUsers(forConfig: self.config)
        }
    }
    
}

#Preview {
    UserListView(config: .explore)
}
