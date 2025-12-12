//
//  MatchesStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

struct LocalMatch {
    let id: Int
    let sportId: Int
    let competitionId: Int
    let homeTeamName: String
    let homeTeamImage: URL
    let awayTeamName: String
    let awayTeamImage: URL
    let scheduledAt: Date
    let status: String
    let currentTime: String?
    let homeScore: Int?
    let awayScore: Int?
}

protocol MatchesStore {
    func insert(_ matches: [LocalMatch]) async throws
    func fetch() async throws -> [LocalMatch]
    func deleteCachedMatches() async throws
}
