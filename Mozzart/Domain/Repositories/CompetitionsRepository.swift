//
//  CompetitionsRepository.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol CompetitionsRepository {
    func fetchLocal() async throws -> [Competition]
    func fetchRemote() async throws -> [Competition]
}
