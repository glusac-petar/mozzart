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
        }
        .scrollIndicators(.hidden)
        .scrollBounceBehavior(.basedOnSize)
        .background(Color.primaryBackground)
    }
    
    private func makeSportsView() -> some View {
        SportsView(
            sports: .constant(nil),
            selectedSportId: .constant(nil)
        )
        .padding([.top, .leading], 16)
    }
    
    private func makeLiveMatchesView() -> some View {
        LiveMatchesView(
            title: viewModel.liveMatchesTitle,
            matches: .constant(nil)
        )
        .padding(.horizontal, 16)
        .padding(.top, 40)
    }
}
