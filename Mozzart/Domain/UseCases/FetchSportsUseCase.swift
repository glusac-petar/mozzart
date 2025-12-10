//
//  FetchSportsUseCase.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol FetchSportsUseCaseProtocol {
    func execute() -> AsyncStream<SportsResult>
}

final class FetchSportsUseCase {
    private let repository: SportsRepository
    
    init(repository: SportsRepository) {
        self.repository = repository
    }
}

extension FetchSportsUseCase: FetchSportsUseCaseProtocol {
    func execute() -> AsyncStream<SportsResult> {
        repository.fetchSports()
    }
}
