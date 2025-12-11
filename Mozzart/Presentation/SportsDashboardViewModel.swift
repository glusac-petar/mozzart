//
//  SportsDashboardViewModel.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

final class SportsDashboardViewModel: ObservableObject {
    private let fetchSportsUseCase: FetchSportsUseCaseProtocol
    private let fetchCompetitionsUseCase: FetchCompetitionsUseCaseProtocol
    private let fetchMatchesUseCase: FetchMatchesUseCaseProtocol
    
    let liveMatchesTitle = "LIVE MATCHSE"
    
    init(
        fetchSportsUseCase: FetchSportsUseCaseProtocol,
        fetchCompetitionsUseCase: FetchCompetitionsUseCaseProtocol,
        fetchMatchesUseCase: FetchMatchesUseCaseProtocol
    ) {
        self.fetchSportsUseCase = fetchSportsUseCase
        self.fetchCompetitionsUseCase = fetchCompetitionsUseCase
        self.fetchMatchesUseCase = fetchMatchesUseCase
    }
}
