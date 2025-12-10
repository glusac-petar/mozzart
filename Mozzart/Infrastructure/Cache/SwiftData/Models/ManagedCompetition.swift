//
//  ManagedCompetition.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

@Model
final class ManagedCompetition {
    @Attribute(.unique) var id: Int
    var sportId: Int
    var name: String
    var image: URL
    
    init(
        id: Int,
        sportId: Int,
        name: String,
        image: URL
    ) {
        self.id = id
        self.sportId = sportId
        self.name = name
        self.image = image
    }
}
