//
//  MatchesLocalDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol MatchesLocalDataSourcing {
    func insert(_ matches: [Match]) async throws
    func fetch() async throws -> [Match]
    func deleteCachedMatches() async throws
}

actor MatchesLocalDataSource {
    private let store: MatchesStore
    
    init(store: MatchesStore) {
        self.store = store
    }
}

extension MatchesLocalDataSource: MatchesLocalDataSourcing {
    func insert(_ matches: [Match]) async throws {
        let localMatches = matches.map { $0.toLocal() }
        try await store.insert(localMatches)
    }
    
    func fetch() async throws -> [Match] {
        try store.fetch().map { $0.toModel() }
    }
    
    func deleteCachedMatches() async throws {
        try store.deleteCachedMatches()
    }
}

private extension Match {
    func toLocal() -> LocalMatch {
        LocalMatch(
            id: id,
            sportId: sportId,
            competitionId: competitionId,
            homeTeamName: homeTeam.name,
            homeTeamImage: homeTeam.image,
            awayTeamName: awayTeam.name,
            awayTeamImage: awayTeam.image,
            scheduledAt: scheduledAt,
            status: liveMatchData == nil ? "PRE_MATCH" : "LIVE",
            currentTime: liveMatchData?.currentTime,
            homeScore: liveMatchData?.homeScore,
            awayScore: liveMatchData?.awayScore
        )
    }
    
    private var liveMatchData: Status.LiveMatchData? {
        guard case let .live(data) = status else {
            return nil
        }
        return data
    }
}

private extension LocalMatch {
    func toModel() -> Match {
        Match(
            id: id,
            sportId: sportId,
            competitionId: competitionId,
            homeTeam: .init(
                name: homeTeamName,
                image: homeTeamImage
            ),
            awayTeam: .init(
                name: awayTeamName,
                image: awayTeamImage
            ),
            scheduledAt: scheduledAt,
            status: getStatus()
        )
    }
    
    private func getStatus() -> Match.Status {
        guard let currentTime, let homeScore, let awayScore, status == "LIVE" else {
            return .prematch
        }
        return .live(
            .init(
                currentTime: currentTime,
                homeScore: homeScore,
                awayScore: awayScore
            )
        )
    }
}
