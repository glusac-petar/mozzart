//
//  LiveMatchViewData.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

struct LiveMatchViewData: Identifiable {
    let id: Int
    var league: League?
    var homeTeam: Team
    var awayTeam: Team
    var liveData: LiveMatchData
    
    struct League {
        let name: String
        let imageURL: URL
        var imageData: Data?
    }
    
    struct Team {
        let name: String
        let imageURL: URL
        var imageData: Data?
    }
    
    struct LiveMatchData {
        let currentTime: String
        let homeScore: String
        let awayScore: String
    }
}
