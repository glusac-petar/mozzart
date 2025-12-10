//
//  SportsStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

struct LocalSport {
    let id: Int
    let name: String
    let image: URL
}

protocol SportsStore {
    func insert(_ sports: [LocalSport]) async throws
    func fetch() throws -> [LocalSport]
    func deleteCachedSports() throws
}
