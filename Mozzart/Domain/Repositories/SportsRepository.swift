//
//  SportsRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

struct SportsResult {
    let source: Source
    let sports: [Sport]?
    
    enum Source {
        case local
        case remote
    }
}

protocol SportsRepository {
    func fetchSports() -> AsyncStream<SportsResult>
}
