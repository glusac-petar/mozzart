//
//  PreMatchViewData.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

struct PreMatchViewData: Identifiable {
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
        var imageData: Data?
    }
    
    struct Team {
        let name: String
        let imageURL: URL
        var imageData: Data?
    }
    
    enum TimePeriod: CaseIterable {
        case today
        case tomorrow
        case thisWeek
        case nextWeek
        
        var name: String {
            switch self {
            case .today:
                return "Today"
            case .tomorrow:
                return "Tomorrow"
            case .thisWeek:
                return "This week"
            case .nextWeek:
                return "Next week"
            }
        }
    }
    
    init?(_ match: Match, league: League? = nil, scheduledAt: String, period: TimePeriod) {
        self.id = match.id
        self.competitionId = match.competitionId
        self.league = league
        self.homeTeam = .init(name: match.homeTeam.name, imageURL: match.homeTeam.image)
        self.awayTeam = .init(name: match.awayTeam.name, imageURL: match.awayTeam.image)
        self.scheduledAt = scheduledAt
        self.period = period
    }
}
