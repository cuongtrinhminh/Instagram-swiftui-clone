//
//  UserStatView.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 29/1/26.
//

import SwiftUI

struct UserStatView: View {
    
    let value: Int
    let title: String
    
    var body: some View {
        VStack {
            Text("\(value)")
                .font(.subheadline)
                .fontWeight(.semibold)
            
            Text(title)
                .font(.footnote)

        }
        .opacity(value == 0 ? 0.5 : 1.0)
        .frame(width: 72)
    }
}

#Preview {
    UserStatView(value: 0, title: "Posts")
}
