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
    
    var isLive: Bool {
        liveMatchData != nil
    }
    
    var liveMatchData: Status.LiveMatchData? {
        guard case let .live(data) = status else {
            return nil
        }
        return data
    }
    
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
