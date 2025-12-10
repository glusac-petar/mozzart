//
//  CompetitionsMapper.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

enum CompetitionsMapper {
    private struct Item: Decodable {
        let id: Int
        let sportId: Int
        let name: String
        let competitionIconUrl: URL
        
        var competition: Competition {
            Competition(
                id: id,
                sportId: sportId,
                name: name,
                image: competitionIconUrl
            )
        }
    }
    
    static func map(_ data: Data, from response: HTTPURLResponse) throws -> [Competition] {
        guard response.isOK, let items = try? JSONDecoder().decode([Item].self, from: data) else {
            throw URLError(.badServerResponse)
        }
        return items.map(\.competition)
    }
}
