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
    
    var body: some View {
        ScrollView {
            makeSportsView()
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
}

#Preview {
    SportsDashboardView()
}
