//
//  LiveMatchViewData.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

struct LiveMatchViewData: Identifiable, Equatable {
    let id: Int
    let competitionId: Int
    var league: League?
    var homeTeam: Team
    var awayTeam: Team
    var liveData: LiveMatchData
    
    struct League {
        let name: String
        let imageURL: URL
    }
    
    struct Team {
        let name: String
        let imageURL: URL
    }
    
    struct LiveMatchData {
        let currentTime: String
        let homeScore: String
        let awayScore: String
    }
    
    init?(_ match: Match, league: League? = nil) {
        guard let liveMatchData = match.liveMatchData else {
            return nil
        }
        self.id = match.id
        self.competitionId = match.competitionId
        self.league = league
        self.homeTeam = .init(name: match.homeTeam.name, imageURL: match.homeTeam.image)
        self.awayTeam = .init(name: match.awayTeam.name, imageURL: match.awayTeam.image)
        self.liveData = .init(currentTime: liveMatchData.currentTime, homeScore: String(liveMatchData.homeScore), awayScore: String(liveMatchData.homeScore))
    }
    
    static func == (lhs: LiveMatchViewData, rhs: LiveMatchViewData) -> Bool {
        return lhs.id == rhs.id
    }
}
