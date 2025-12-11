//
//  SportsDashboardView.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import SwiftUI

struct SportsDashboardView: View {
    @ObservedObject private var viewModel: SportsDashboardViewModel
    
    init(viewModel: SportsDashboardViewModel) {
        _viewModel = .init(wrappedValue: viewModel)
    }
    
    var body: some View {
        ScrollView {
            makeSportsView()
            makeLiveMatchesView()
            makePreMatchesView()
        }
        .scrollIndicators(.hidden)
        .scrollBounceBehavior(.basedOnSize)
        .background(Color.primaryBackground)
        .task { await viewModel.fetchSports() }
        .task { await viewModel.fetchCompetitions() }
        .task { await viewModel.fetchMatches() }
    }
    
    private func makeSportsView() -> some View {
        SportsView(
            sports: $viewModel.allSports,
            selectedSportId: $viewModel.selectedSportId
        )
        .padding([.top, .leading], 16)
    }
    
    private func makeLiveMatchesView() -> some View {
        LiveMatchesView(
            title: viewModel.liveMatchesTitle,
            matches: $viewModel.allLiveMatches
        )
        .padding(.horizontal, 16)
        .padding(.top, 40)
    }
    
    private func makePreMatchesView() -> some View {
        PreMatchesView(
            title: viewModel.preMatchesTitle,
            matches: $viewModel.allPreMatches,
            selectedPeriod: $viewModel.selectedTimePeriod
        )
        .padding([.top, .leading], 16)
        .padding(.top, 20)
    }
}
