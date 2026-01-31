//
//  UploadPostViewModel.swift
//  InstagramClone
//
//  Created by Trịnh Cường on 31/1/26.
//

import Foundation
import PhotosUI
import SwiftUI
import Combine

@MainActor
class UploadPostViewModel: ObservableObject {

    @Published var selectedImage: PhotosPickerItem? {
        didSet { Task { await loadImage(fromItem: selectedImage) } }
    }
    
    @Published var postImage: Image?

    func loadImage(fromItem item: PhotosPickerItem?) async {
        guard let item else { return }
        
        guard let data = try? await item.loadTransferable(type: Data.self) else { return }
        
        guard let uiImage = UIImage(data: data) else { return }
        
        postImage = Image(uiImage: uiImage)
    }
    
}
