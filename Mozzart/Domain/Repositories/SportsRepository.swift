//
//  SportsRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol SportsRepository {
    func fetchLocal() async throws -> [Sport]
    func fetchRemote() async throws -> [Sport]
}
