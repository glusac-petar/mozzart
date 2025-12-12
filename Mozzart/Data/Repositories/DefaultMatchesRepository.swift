//
//  DefaultMatchesRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

final class DefaultMatchesRepository {
    private let remote: MatchesRemoteDataSourcing
    private let local: MatchesLocalDataSourcing
    
    init(remote: MatchesRemoteDataSourcing, local: MatchesLocalDataSourcing) {
        self.remote = remote
        self.local = local
    }
}

extension DefaultMatchesRepository: MatchesRepository {
    func fetchLocal() async throws -> [Match] {
        try await local.fetch()
    }
    
    func fetchRemote() async throws -> [Match] {
        let matches = try await remote.fetch()
        await cache(matches)
        return matches
    }
    
    private func cache(_ matches: [Match]) async {
        do {
            try await local.deleteCachedMatches()
            try await local.insert(matches)
        }
        catch {
            return
        }
    }
}
