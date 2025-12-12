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
            fetchDashboardEventsUseCase: FetchDashboardEventsUseCase(
                sportsRepository: sportsRepository,
                competitionsRepository: competitionsRepository,
                matchesRepository: matchesRepository
            )
        )
        return SportsDashboardView(viewModel: viewModel)
    }
}
