//
//  LiveMatchesView.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import SwiftUI

struct LiveMatchesView: View {
    let title: String
    @Binding var matches: [LiveMatchViewData]?
    
    var body: some View {
        if let matches {
            makeLiveMatchesView(using: matches)
        }
        else {
            makeSkeletonView()
        }
    }
    
    @ViewBuilder
    private func makeLiveMatchesView(using matches: [LiveMatchViewData]) -> some View {
        if !matches.isEmpty {
            VStack(alignment: .leading, spacing: 15) {
                makeHeaderView()
                ForEach(matches) { match in
                    makeMatchView(using: match)
                }
            }
            .frame(maxWidth: .infinity)
        }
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
    
    private func makeMatchView(using match: LiveMatchViewData) -> some View {
        VStack {
            makeMatchStatusView(for: match.league, currentTime: match.liveData.currentTime)
            makeTeamView(for: match.homeTeam, score: match.liveData.homeScore)
            makeTeamView(for: match.awayTeam, score: match.liveData.awayScore)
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
    
    private func makeMatchStatusView(for league: LiveMatchViewData.League?, currentTime: String?) -> some View {
        HStack {
            if let data = league?.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 16)
            }
            else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 16)
                    .foregroundStyle(Color.secondary)
            }
            if let name = league?.name {
                Text(name)
                    .foregroundColor(Color.secondary)
                    .font(.caption)
            }
            if let currentTime {
                HStack {
                    Image(systemName: "play.rectangle")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 14)
                    Text(currentTime)
                        .font(.caption)
                }
                .foregroundStyle(Color.tertiary)
                .padding(.leading)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private func makeTeamView(for team: LiveMatchViewData.Team, score: String) -> some View {
        HStack {
            if let data = team.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 25)
            }
            else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 16)
            }
            Text(team.name)
                .font(.headline)
                .fontWeight(.bold)

            Spacer()
            
            Text(score)
                .font(.headline)
                .fontWeight(.bold)
        }
        .foregroundStyle(.white)
        .padding(.top)
    }
    
    private func makeSkeletonView() -> some View {
        VStack(alignment: .leading, spacing: 15) {
            ShimmerView()
                .frame(width: 135, height: 20)
                .clipShape(.rect(cornerRadius: 5))
                .padding(.bottom, 15)
            ForEach(0..<2) { _ in
                ShimmerView()
                    .frame(height: 135)
                    .clipShape(.rect(cornerRadius: 10))
            }
        }
    }
}

#Preview {
    LiveMatchesView(
        title: "LIVE MATCHES",
        matches: .constant(nil)
    )
    .padding()
    .background(Color.primaryBackground)
}
