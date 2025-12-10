//
//  FetchCompetitionsUseCase.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol FetchCompetitionsUseCaseProtocol {
    func execute() -> AsyncStream<CompetitionsResult>
}

final class FetchCompetitionsUseCase {
    private let repository: CompetitionsRepository
    
    init(repository: CompetitionsRepository) {
        self.repository = repository
    }
}

extension FetchCompetitionsUseCase: FetchCompetitionsUseCaseProtocol {
    func execute() -> AsyncStream<CompetitionsResult> {
        repository.fetchCompetitions()
    }
}
