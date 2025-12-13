//
//  SwiftDataStore+ImageStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 13/12/25.
//

import Foundation
import SwiftData

extension SwiftDataStore: ImageStore {
    func insert(_ imageData: Data, url: URL) async throws {
        let image = ManagedImage(url: url, data: imageData)
        modelContext.insert(image)
        try modelContext.save()
    }
    
    func fetch(url: URL) async throws -> Data? {
        let fetchDescriptor = FetchDescriptor(predicate: #Predicate<ManagedImage> { $0.url == url })
        guard let image = try modelContext.fetch(fetchDescriptor).first else {
            return nil
        }
        return image.data
    }
    
    func delete(url: URL) async throws {
        try modelContext.delete(model: ManagedImage.self, where: #Predicate { $0.url == url })
    }
}
