//
//  SportViewData.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

struct SportViewData: Identifiable {
    let id: Int
    let name: String
    let imageURL: URL
    var imageData: Data?
    
    init(model: Sport) {
        self.id = model.id
        self.name = model.name
        self.imageURL = model.image
    }
}
