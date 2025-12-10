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
    func fetchCompetitions() -> AsyncStream<CompetitionsResult> {
        AsyncStream { continuation in
            fetchCachedCompetitions(continuation)
            fetchRemoteCompetitions(continuation)
        }
    }
    
    private func fetchCachedCompetitions(_  continuation: AsyncStream<CompetitionsResult>.Continuation) {
        Task {
            let competitions = try await local.fetch()
            let result = CompetitionsResult(source: .local, competitions: competitions)
            continuation.yield(result)
        }
    }
    
    private func fetchRemoteCompetitions(_  continuation: AsyncStream<CompetitionsResult>.Continuation) {
        Task {
            do {
                let competitions = try await remote.fetchCompetitions()
                let result = CompetitionsResult(source: .remote, competitions: competitions)
                continuation.yield(result)
                await cache(competitions)
            }
            catch {
                let result = CompetitionsResult(source: .remote, competitions: nil)
                continuation.yield(result)
            }
            continuation.finish()
        }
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

