//
//  InMemoryStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

final class InMemoryStore {
    private var sportsCache: [LocalSport]?
    private var competitionsCache: [LocalCompetition]?
    private var matchesCache: [LocalMatch]?
    private var imagesCache: [URL:Data] = [:]
}

extension InMemoryStore: SportsStore {
    func insert(_ sports: [LocalSport]) async throws {
        sportsCache = sports
    }
    
    func fetch() throws -> [LocalSport] {
        sportsCache ?? []
    }
    
    func deleteCachedSports() throws {
        sportsCache = nil
    }
}

extension InMemoryStore: CompetitionsStore {
    func insert(_ competitions: [LocalCompetition]) async throws {
        competitionsCache = competitions
    }
    
    func fetch() throws -> [LocalCompetition] {
        competitionsCache ?? []
    }
    
    func deleteCachedCompetitions() throws {
        competitionsCache = nil
    }
}

extension InMemoryStore: MatchesStore {
    func insert(_ matches: [LocalMatch]) async throws {
        matchesCache = matches
    }
    
    func fetch() throws -> [LocalMatch] {
        matchesCache ?? []
    }
    
    func deleteCachedMatches() throws {
        matchesCache = nil
    }
}

extension InMemoryStore: ImageStore {
    func insert(_ imageData: Data, url: URL) async throws {
        imagesCache[url] = imageData
    }
    
    func fetch(url: URL) async throws -> Data? {
        imagesCache[url]
    }
    
    func delete(url: URL) async throws {
        imagesCache[url] = nil
    }
}
