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
    
    @Published var allSports: [SportViewData]?
    @Published var selectedSportId: Int?
    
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

extension SportsDashboardViewModel {
    func fetchSports() async {
        for await result in fetchSportsUseCase.execute() {
            switch result.source {
            case .local:
                guard let sports = result.sports else {
                    return
                }
                await displaySports(sports)
            case .remote:
                await displaySports(result.sports)
            }
        }
    }
    
    @MainActor
    private func displaySports(_ sports: [Sport]?) {
        allSports = sports?.map(SportViewData.init) ?? []
        selectedSportId = allSports?.first?.id
    }
}
