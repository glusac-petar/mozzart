//
//  SwiftDataStore+MatchesStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

extension SwiftDataStore: MatchesStore {
    func insert(_ matches: [LocalMatch]) async throws {
        try modelContext.transaction {
            matches.forEach {
                modelContext.insert($0.toManaged())
            }
            try modelContext.save()
        }
    }
    
    func fetch() throws -> [LocalMatch] {
        let primarySortDescriptor = SortDescriptor(\ManagedMatch.id)
        let secondarySortDescriptor = SortDescriptor(\ManagedMatch.scheduledAt)
        let fetchDescriptor = FetchDescriptor(sortBy: [primarySortDescriptor, secondarySortDescriptor])
        let matches = try modelContext.fetch(fetchDescriptor)
        return matches.toLocal()
    }
    
    func deleteCachedMatches() throws {
        try modelContext.delete(model: ManagedMatch.self)
        try modelContext.save()
    }
}

private extension LocalMatch {
    func toManaged() -> ManagedMatch {
        ManagedMatch(
            id: id,
            sportId: sportId,
            competitionId: competitionId,
            homeTeamName: homeTeamName,
            homeTeamImage: homeTeamImage,
            awayTeamName: awayTeamName,
            awayTeamImage: awayTeamImage,
            scheduledAt: scheduledAt,
            status: status,
            currentTime: currentTime,
            homeScore: homeScore,
            awayScore: awayScore
        )
    }
}

private extension Array where Element == ManagedMatch {
    func toLocal() -> [LocalMatch] {
        map {
            LocalMatch(
                id: $0.id,
                sportId: $0.sportId,
                competitionId: $0.competitionId,
                homeTeamName: $0.homeTeamName,
                homeTeamImage: $0.homeTeamImage,
                awayTeamName: $0.awayTeamName,
                awayTeamImage: $0.awayTeamImage,
                scheduledAt: $0.scheduledAt,
                status: $0.status,
                currentTime: $0.currentTime,
                homeScore: $0.homeScore,
                awayScore: $0.awayScore
            )
        }
    }
}
