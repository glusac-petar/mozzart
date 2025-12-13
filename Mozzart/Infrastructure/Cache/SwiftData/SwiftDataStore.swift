//
//  SwiftDataStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

@ModelActor
actor SwiftDataStore {
    private static let persistentModels: [any PersistentModel.Type] = [
        ManagedSport.self,
        ManagedCompetition.self,
        ManagedMatch.self,
        ManagedImage.self
    ]
    
    enum Error: Swift.Error {
        case storeInitializationFailed(Swift.Error)
    }
    
    init(storeURL: URL) throws {
        do {
            let schema = Schema(SwiftDataStore.persistentModels)
            let configuration = ModelConfiguration(url: storeURL)
            let modelContainer = try ModelContainer(for: schema, configurations: configuration)
            self.init(modelContainer: modelContainer)
        }
        catch {
            throw Error.storeInitializationFailed(error)
        }
    }
}
