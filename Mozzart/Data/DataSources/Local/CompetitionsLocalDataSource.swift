//
//  CompetitionsLocalDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol CompetitionsLocalDataSourcing {
    func insert(_ competitions: [Competition]) async throws
    func fetch() async throws -> [Competition]
    func deleteCachedCompetitions() async throws
}

final class CompetitionsLocalDataSource {
    private let store: CompetitionsStore
    
    init(store: CompetitionsStore) {
        self.store = store
    }
}

extension CompetitionsLocalDataSource: CompetitionsLocalDataSourcing {
    func insert(_ competitions: [Competition]) async throws {
        try await store.insert(competitions.toLocal())
    }
    
    func fetch() async throws -> [Competition] {
        try await store.fetch().toModel()
    }
    
    func deleteCachedCompetitions() async throws {
        try await store.deleteCachedCompetitions()
    }
}

private extension Array where Element == Competition {
    func toLocal() -> [LocalCompetition] {
        map {
            LocalCompetition(
                id: $0.id,
                sportId: $0.sportId,
                name: $0.name,
                image: $0.image
            )
        }
    }
}

private extension Array where Element == LocalCompetition {
    func toModel() -> [Competition] {
        map {
            Competition(
                id: $0.id,
                sportId: $0.sportId,
                name: $0.name,
                image: $0.image
            )
        }
    }
}
