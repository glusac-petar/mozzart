//
//  MatchesRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

struct MatchesResult {
    let source: Source
    let matches: [Match]?
    
    enum Source {
        case local
        case remote
    }
}

protocol MatchesRepository {
    func fetchMatches() -> AsyncStream<MatchesResult>
}
