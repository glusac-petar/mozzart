//
//  DashboardUIComposer.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import SwiftUI

enum UIComposer {
    static func dashboardComposedWith(
        sportsRepository: SportsRepository,
        competitionsRepository: CompetitionsRepository,
        matchesRepository: MatchesRepository
    ) -> some View {
        let viewModel = SportsDashboardViewModel(
            fetchSportsUseCase: FetchSportsUseCase(
                repository: sportsRepository
            ),
            fetchCompetitionsUseCase: FetchCompetitionsUseCase(
                repository: competitionsRepository
            ),
            fetchMatchesUseCase: FetchMatchesUseCase(
                repository: matchesRepository
            )
        )
        return SportsDashboardView(viewModel: viewModel)
    }
}
