//
//  MatchesStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol MatchesStore {
    func insert(_ matches: [LocalMatch]) async throws
    func fetch() throws -> [LocalMatch]
    func deleteCachedMatches() throws
}
