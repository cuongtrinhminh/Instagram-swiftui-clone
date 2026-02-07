//
//  IGTextFiledModifier.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 30/1/26.
//

import SwiftUI


struct IGTextFieldModifier: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(8)
            .padding(.horizontal, 24)
    }
    
}
