//
//  SwiftDataStore+CompetitionsStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

extension SwiftDataStore: CompetitionsStore {
    func insert(_ competitions: [LocalCompetition]) async throws {
        try context.transaction {
            competitions.forEach {
                context.insert($0.toManaged())
            }
            try context.save()
        }
    }
    
    func fetch() throws -> [LocalCompetition] {
        let sortDescriptor = SortDescriptor(\ManagedCompetition.id)
        let fetchDescriptor = FetchDescriptor(sortBy: [sortDescriptor])
        let competitions = try context.fetch(fetchDescriptor)
        return competitions.toLocal()
    }
    
    func deleteCachedCompetitions() throws {
        try context.delete(model: ManagedCompetition.self)
        try context.save()
    }
}

private extension LocalCompetition {
    func toManaged() -> ManagedCompetition {
        ManagedCompetition(
            id: id,
            sportId: sportId,
            name: name,
            image: image
        )
    }
}

private extension Array where Element == ManagedCompetition {
    func toLocal() -> [LocalCompetition] {
        map {
            .init(
                id: $0.id,
                sportId: $0.sportId,
                name: $0.name,
                image: $0.image
            )
        }
    }
}
