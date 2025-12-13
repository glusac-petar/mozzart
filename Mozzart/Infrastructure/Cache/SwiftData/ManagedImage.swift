//
//  ManagedImage.swift
//  Mozzart
//
//  Created by Petar Glusac on 13/12/25.
//

import Foundation
import SwiftData

@Model
final class ManagedImage {
    @Attribute(.unique) var url: URL
    var data: Data
    
    init(
        url: URL,
        data: Data
    ) {
        self.url = url
        self.data = data
    }
}
