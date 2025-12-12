//
//  DefaultSportsRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

final class DefaultSportsRepository {
    private let remote: SportsRemoteDataSourcing
    private let local: SportsLocalDataSourcing
    
    init(remote: SportsRemoteDataSourcing, local: SportsLocalDataSourcing) {
        self.remote = remote
        self.local = local
    }
}

extension DefaultSportsRepository: SportsRepository {
    func fetchLocal() async throws -> [Sport] {
        try await local.fetch()
    }
    
    func fetchRemote() async throws -> [Sport] {
        let sports = try await remote.fetch()
        await cache(sports)
        return sports
    }
    
    private func cache(_ sports: [Sport]) async {
        do {
            try await local.deleteCachedSports()
            try await local.insert(sports)
        }
        catch {
            return
        }
    }
}
