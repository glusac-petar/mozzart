//
//  SportsMapper.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

enum SportsMapper {
    private struct Item: Decodable {
        let id: Int
        let name: String
        let sportIconUrl: URL
        
        var sport: Sport {
            Sport(
                id: id,
                name: name,
                image: sportIconUrl
            )
        }
    }
    
    static func map(_ data: Data, from response: HTTPURLResponse) throws -> [Sport] {
        guard response.isOK, let items = try? JSONDecoder().decode([Item].self, from: data) else {
            throw URLError(.badServerResponse)
        }
        return items.map(\.sport)
    }
}
