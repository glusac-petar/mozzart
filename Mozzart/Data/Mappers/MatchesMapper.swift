//
//  MatchesMapper.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

enum MatchesMapper {
    private struct Item: Decodable {
        let id: Int
        let sportId: Int
        let competitionId: Int
        let homeTeam: String
        let awayTeam: String
        let homeTeamAvatar: URL
        let awayTeamAvatar: URL
        let date: Date
        let status: String
        let currentTime: String?
        let result: Result?
        
        struct Result: Decodable {
            let home: Int
            let away: Int
        }
        
        var match: Match {
            Match(
                id: id,
                sportId: sportId,
                competitionId: competitionId,
                homeTeam: .init(
                    name: homeTeam,
                    image: homeTeamAvatar
                ),
                awayTeam: .init(
                    name: awayTeam,
                    image: awayTeamAvatar
                ),
                scheduledAt: date,
                status: makeStatus()
            )
        }
        
        private func makeStatus() -> Match.Status {
            guard status == "LIVE", let currentTime, let result else {
                return .prematch
            }
            return .live(
                .init(
                    currentTime: currentTime,
                    homeScore: result.home,
                    awayScore: result.away
                )
            )
        }
    }
    
    static func map(_ data: Data, from response: HTTPURLResponse) throws -> [Match] {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .formatted(dateFormatter)
        
        guard response.isOK, let items = try? decoder.decode([Item].self, from: data) else {
            throw URLError(.badServerResponse)
        }
        return items.compactMap(\.match)
    }
}
