//
//  DefaultCompetitionsRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

final class DefaultCompetitionsRepository {
    private let remote: CompetitionsRemoteDataSourcing
    private let local: CompetitionsLocalDataSourcing
    
    init(remote: CompetitionsRemoteDataSourcing, local: CompetitionsLocalDataSourcing) {
        self.remote = remote
        self.local = local
    }
}

extension DefaultCompetitionsRepository: CompetitionsRepository {
    func fetchLocal() async throws -> [Competition] {
        try await local.fetch()
    }
    
    func fetchRemote() async throws -> [Competition] {
        let competitions = try await remote.fetch()
        await cache(competitions)
        return competitions
    }
    
    private func cache(_ sports: [Competition]) async {
        do {
            try await local.deleteCachedCompetitions()
            try await local.insert(sports)
        }
        catch {
            return
        }
    }
}

