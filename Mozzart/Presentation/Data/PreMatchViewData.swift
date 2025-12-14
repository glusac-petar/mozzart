//
//  PreMatchViewData.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

struct PreMatchViewData: Identifiable, Equatable {
    let id: Int
    let competitionId: Int
    var league: League?
    var homeTeam: Team
    var awayTeam: Team
    let scheduledAt: String
    let period: TimePeriod
    
    struct League {
        let name: String
        let imageURL: URL
    }
    
    struct Team {
        let name: String
        let imageURL: URL
    }
    
    init(_ match: Match, league: League? = nil, scheduledAt: String, period: TimePeriod) {
        self.id = match.id
        self.competitionId = match.competitionId
        self.league = league
        self.homeTeam = .init(name: match.homeTeam.name, imageURL: match.homeTeam.image)
        self.awayTeam = .init(name: match.awayTeam.name, imageURL: match.awayTeam.image)
        self.scheduledAt = scheduledAt
        self.period = period
    }
    
    static func == (lhs: PreMatchViewData, rhs: PreMatchViewData) -> Bool {
        return lhs.id == rhs.id
    }
}
