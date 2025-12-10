//
//  SwiftData+SportsStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

extension SwiftDataStore: SportsStore {
    func insert(_ sports: [LocalSport]) async throws {
        try context.transaction {
            sports.forEach {
                context.insert($0.toManaged())
            }
            try context.save()
        }
    }
    
    func fetch() throws -> [LocalSport] {
        let sortDescriptor = SortDescriptor(\ManagedSport.id)
        let fetchDescriptor = FetchDescriptor<ManagedSport>(sortBy: [sortDescriptor])
        let sports = try context.fetch(fetchDescriptor)
        return sports.toLocal()
    }
    
    func deleteCachedSports() throws {
        try context.delete(model: ManagedSport.self)
        try context.save()
    }
}

private extension LocalSport {
    func toManaged() -> ManagedSport {
        ManagedSport(
            id: id,
            name: name,
            image: image
        )
    }
}

private extension Array where Element == ManagedSport {
    func toLocal() -> [LocalSport] {
        map {
            LocalSport(
                id: $0.id,
                name: $0.name,
                image: $0.image
            )
        }
    }
}
