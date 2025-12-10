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
    func fetchSports() -> AsyncStream<SportsResult> {
        AsyncStream { continuation in
            fetchCachedSports(continuation)
            fetchRemoteSports(continuation)
        }
    }
    
    private func fetchCachedSports(_  continuation: AsyncStream<SportsResult>.Continuation) {
        Task {
            let sports = try await local.fetch()
            let result = SportsResult(source: .local, sports: sports)
            continuation.yield(result)
        }
    }
    
    private func fetchRemoteSports(_  continuation: AsyncStream<SportsResult>.Continuation) {
        Task {
            do {
                let sports = try await remote.fetchSports()
                let result = SportsResult(source: .remote, sports: sports)
                continuation.yield(result)
                await cache(sports)
            }
            catch {
                let result = SportsResult(source: .remote, sports: nil)
                continuation.yield(result)
            }
            continuation.finish()
        }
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
