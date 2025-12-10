//
//  CompetitionsStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol CompetitionsStore {
    func insert(_ competitions: [LocalCompetition]) async throws
    func fetch() throws -> [LocalCompetition]
    func deleteCachedCompetitions() throws
}
