//
//  FetchMatchesUseCase.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol FetchMatchesUseCaseProtocol {
    func execute() -> AsyncStream<MatchesResult>
}

final class FetchMatchesUseCase {
    private let repository: MatchesRepository
    
    init(repository: MatchesRepository) {
        self.repository = repository
    }
}

extension FetchMatchesUseCase: FetchMatchesUseCaseProtocol {
    func execute() -> AsyncStream<MatchesResult> {
        repository.fetchMatches()
    }
}
