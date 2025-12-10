//
//  SwiftDataStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

final class SwiftDataStore {
    private static let persistentModels: [any PersistentModel.Type] = [
        ManagedSport.self,
        ManagedCompetition.self,
        ManagedMatch.self
    ]
    
    private let container: ModelContainer
    let context: ModelContext
    
    enum Error: Swift.Error {
        case storeInitializationFailed(Swift.Error)
    }
    
    init(storeURL: URL) throws {
        do {
            let schema = Schema(SwiftDataStore.persistentModels)
            let configuration = ModelConfiguration(url: storeURL)
            container = try ModelContainer(for: schema, configurations: configuration)
            context = ModelContext(container)
            context.autosaveEnabled = false
        }
        catch {
            throw Error.storeInitializationFailed(error)
        }
    }
}
