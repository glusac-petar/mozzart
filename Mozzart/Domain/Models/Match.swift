//
//  Match.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

struct Match {
    let id: Int
    let sportId: Int
    let competitionId: Int
    let homeTeam: Team
    let awayTeam: Team
    let scheduledAt: Date
    let status: Status
    
    struct Team {
        let name: String
        let image: URL
    }
    
    enum Status {
        case prematch
        case live(LiveMatchData)
        
        struct LiveMatchData {
            let currentTime: String
            let homeScore: Int
            let awayScore: Int
        }
    }
}
