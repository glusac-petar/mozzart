//
//  ManagedMatch.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation
import SwiftData

@Model
final class ManagedMatch {
    @Attribute(.unique) var id: Int
    var sportId: Int
    var competitionId: Int
    var homeTeamName: String
    var homeTeamImage: URL
    var awayTeamName: String
    var awayTeamImage: URL
    var scheduledAt: Date
    var status: String
    var currentTime: String?
    var homeScore: Int?
    var awayScore: Int?
    
    init(
        id: Int,
        sportId: Int,
        competitionId: Int,
        homeTeamName: String,
        homeTeamImage: URL,
        awayTeamName: String,
        awayTeamImage: URL,
        scheduledAt: Date,
        status: String,
        currentTime: String?,
        homeScore: Int?,
        awayScore: Int?
    ) {
        self.id = id
        self.sportId = sportId
        self.competitionId = competitionId
        self.homeTeamName = homeTeamName
        self.homeTeamImage = homeTeamImage
        self.awayTeamName = awayTeamName
        self.awayTeamImage = awayTeamImage
        self.scheduledAt = scheduledAt
        self.status = status
        self.currentTime = currentTime
        self.homeScore = homeScore
        self.awayScore = awayScore
    }
}
