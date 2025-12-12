//
//  MatchesRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol MatchesRepository {
    func fetchLocal() async throws -> [Match]
    func fetchRemote() async throws -> [Match]
}
