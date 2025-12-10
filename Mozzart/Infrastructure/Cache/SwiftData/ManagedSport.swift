//
//  ManagedSport.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

@Model
final class ManagedSport {
    @Attribute(.unique) var id: Int
    var name: String
    var image: URL
    
    init(
        id: Int,
        name: String,
        image: URL
    ) {
        self.id = id
        self.name = name
        self.image = image
    }
}
