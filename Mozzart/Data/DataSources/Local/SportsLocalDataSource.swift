//
//  SportsLocalDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol SportsLocalDataSourcing {
    func insert(_ sports: [Sport]) async throws
    func fetch() async throws -> [Sport]
    func deleteCachedSports() async throws
}

final class SportsLocalDataSource {
    private let store: SportsStore
    
    init(store: SportsStore) {
        self.store = store
    }
}

extension SportsLocalDataSource: SportsLocalDataSourcing {
    func insert(_ sports: [Sport]) async throws {
        try await store.insert(sports.toLocal())
    }
    
    func fetch() async throws -> [Sport] {
        try await store.fetch().toModel()
    }
    
    func deleteCachedSports() async throws {
        try await store.deleteCachedSports()
    }
}

private extension Array where Element == Sport {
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

private extension Array where Element == LocalSport {
    func toModel() -> [Sport] {
        map {
            Sport(
                id: $0.id,
                name: $0.name,
                image: $0.image
            )
        }
    }
}
