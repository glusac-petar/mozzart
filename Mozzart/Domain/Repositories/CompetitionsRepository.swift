//
//  CompetitionsRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

struct CompetitionsResult {
    let source: Source
    let competitions: [Competition]?
    
    enum Source {
        case local
        case remote
    }
}

protocol CompetitionsRepository {
    func fetchCompetitions() -> AsyncStream<CompetitionsResult>
}
