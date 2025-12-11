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
    var context: ModelContext {
        let context = ModelContext(container)
        context.autosaveEnabled = false
        return context
    }
    
    enum Error: Swift.Error {
        case storeInitializationFailed(Swift.Error)
    }
    
    init(storeURL: URL) throws {
        do {
            let schema = Schema(SwiftDataStore.persistentModels)
            let configuration = ModelConfiguration(url: storeURL)
            container = try ModelContainer(for: schema, configurations: configuration)
        }
        catch {
            throw Error.storeInitializationFailed(error)
        }
    }
}
