//
//  PreMatchesView.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import SwiftUI

struct PreMatchesView: View {
    typealias Period = PreMatchViewData.TimePeriod
    let periods = Period.allCases
    let title: String
    
    @Binding var matches: [PreMatchViewData]?
    @Binding var selectedPeriod: Period
    
    var body: some View {
        if let matches {
            makePreMatchOffersView(using: matches)
        }
        else {
            makeSkeletonView()
        }
    }
    
    @ViewBuilder
    private func makePreMatchOffersView(using matches: [PreMatchViewData]) -> some View {
        VStack(alignment: .leading, spacing: 15) {
            makeHeaderView()
            makePeriodsView()
            makeMatchesView(using: matches)
        }
        .frame(maxWidth: .infinity)
    }
    
    private func makeHeaderView() -> some View {
        HStack {
            Rectangle()
                .frame(width: 2, height: 20)
                .foregroundStyle(Color.accent)
            Text(title)
                .foregroundStyle(Color.white)
                .font(.headline)
            Spacer()
        }
        .padding(.bottom, 10)
    }
    
    private func makePeriodsView() -> some View {
        ScrollView(.horizontal) {
            HStack(spacing: 12) {
                ForEach(periods, id: \.name) { period in
                    makePeriodView(period: period, isSelected: period == selectedPeriod)
                }
            }
        }
        .scrollIndicators(.hidden)
    }
    
    private func makePeriodView(period: Period, isSelected: Bool) -> some View {
        Text(period.name)
            .foregroundStyle(isSelected ? Color.black : Color.secondary)
            .font(.body)
            .fontWeight(.semibold)
            .padding()
            .background(isSelected ? Color.accent: Color.primary)
            .clipShape(.rect(cornerRadius: 10))
            .onTapGesture { selectedPeriod = period }
    }
    
    private func makeMatchesView(using matches: [PreMatchViewData]) -> some View {
        VStack {
            ForEach(matches) { match in
                makeMatchView(using: match)
                    .padding(.bottom, 10)
            }
        }
        .padding(.top, 15)
    }
    
    private func makeMatchView(using match: PreMatchViewData) -> some View {
        HStack {
            makeTeamView(for: match.homeTeam)
            Spacer()
            makeMatchStatusView(for: match)
            Spacer()
            makeTeamView(for: match.awayTeam)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.secondaryBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.primary)
        )
    }
    
    private func makeTeamView(for team: PreMatchViewData.Team) -> some View {
        VStack(spacing: 15) {
            if let data = team.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 40)
            }
            else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 40)
            }
            Text(team.name)
                .font(.callout)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: 120)
    }
    
    private func makeMatchStatusView(for match: PreMatchViewData) -> some View {
        VStack(spacing: 5) {
            if let data = match.league?.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30)
            }
            else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 30)
                    .foregroundStyle(Color.secondary)
            }
            Text(match.league?.name ?? "Unknwon")
                .foregroundStyle(Color.secondary)
                .font(.footnote)
                .multilineTextAlignment(.center)
            Text(match.period.name)
                .foregroundStyle(Color.white)
                .font(.body)
                .fontWeight(.medium)
                .padding(.top, 5)
            Text(match.scheduledAt)
                .foregroundStyle(Color.white)
                .font(.title2)
                .fontWeight(.bold)
        }
    }
    
    private func makeSkeletonView() -> some View {
        VStack(alignment: .leading, spacing: 15) {
            ShimmerView()
                .frame(width: 170, height: 20)
                .clipShape(.rect(cornerRadius: 5))
                .padding(.bottom, 10)
            HStack(spacing: 12) {
                ForEach(0..<3) { _ in
                    ShimmerView()
                        .frame(width: 100, height: 54)
                        .clipShape(.rect(cornerRadius: 5))
                }
            }
            VStack {
                ForEach(0..<2) { _ in
                    ShimmerView()
                        .frame(height: 145)
                        .clipShape(.rect(cornerRadius: 10))
                        .padding(.trailing, 16)
                        .padding(.bottom, 10)
                }
            }
            .padding(.top, 15)
        }
    }
}

#Preview {
    PreMatchesView(
        title: "PREMATCH OFFERS",
        matches: .constant(nil),
        selectedPeriod: .constant(.today)
    )
    .padding()
    .frame(maxHeight: .infinity)
    .background(Color.primaryBackground)
}
