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
    func fetchMatches() -> AsyncStream<MatchesResult> {
        AsyncStream { continuation in
            fetchCachedMatches(continuation)
            fetchRemoteMatches(continuation)
        }
    }
    
    private func fetchCachedMatches(_  continuation: AsyncStream<MatchesResult>.Continuation) {
        Task {
            let matches = try await local.fetch()
            let result = MatchesResult(source: .local, matches: matches)
            continuation.yield(result)
        }
    }
    
    private func fetchRemoteMatches(_  continuation: AsyncStream<MatchesResult>.Continuation) {
        Task {
            do {
                let matches = try await remote.fetchMatches()
                let result = MatchesResult(source: .remote, matches: matches)
                continuation.yield(result)
                await cache(matches)
            }
            catch {
                let result = MatchesResult(source: .remote, matches: nil)
                continuation.yield(result)
            }
            continuation.finish()
        }
    }
    
    private func cache(_ sports: [Match]) async {
        do {
            try await local.deleteCachedMatches()
            try await local.insert(sports)
        }
        catch {
            return
        }
    }
}
