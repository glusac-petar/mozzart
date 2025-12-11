//
//  SportsDashboardView.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import SwiftUI

struct SportsDashboardView: View {
    @State var sports: [SportViewData]?
    @State var selectedSportId: Int?
    
    @State var matches: [LiveMatchViewData]?
    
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
            sports: $sports,
            selectedSportId: $selectedSportId
        )
        .padding([.top, .leading], 16)
    }
    
    private func makeLiveMatchesView() -> some View {
        LiveMatchesView(
            title: "LIVE MATCHES",
            matches: $matches
        )
        .padding(.horizontal, 16)
        .padding(.top, 40)
    }
}

#Preview {
    SportsDashboardView()
}
