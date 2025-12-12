//
//  CompetitionsStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

struct LocalCompetition {
    let id: Int
    let sportId: Int
    let name: String
    let image: URL
}

protocol CompetitionsStore {
    func insert(_ competitions: [LocalCompetition]) async throws
    func fetch() async throws -> [LocalCompetition]
    func deleteCachedCompetitions() async throws
}
