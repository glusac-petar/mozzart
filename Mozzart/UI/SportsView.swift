//
//  SportsView.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import SwiftUI

struct SportsView: View {
    @Binding var sports: [SportViewData]?
    @Binding var selectedSportId: Int?
    
    var body: some View {
        if let sports {
            makeSportsView(using: sports)
        }
        else {
            makeSkeletonView()
        }
    }
    
    @ViewBuilder
    private func makeSportsView(using sports: [SportViewData]) -> some View {
        if !sports.isEmpty {
            ScrollView(.horizontal) {
                HStack(spacing: 12) {
                    ForEach(sports) { sport in
                        makeSportView(for: sport, isSelected: sport.id == selectedSportId)
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }
    
    private func makeSportView(for sport: SportViewData, isSelected: Bool) -> some View {
        HStack(spacing: 8) {
            if let data = sport.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20)
            }
            else {
                Image(systemName: isSelected ? "photo.fill" : "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20)
                    .foregroundStyle(isSelected ? Color.black : Color.white)
            }
            if isSelected {
                Text(sport.name)
                    .foregroundStyle(Color.black)
                    .font(.body)
                    .fontWeight(.semibold)
            }
        }
        .padding()
        .background(isSelected ? Color.accent : Color.primary)
        .clipShape(.rect(cornerRadius: 10))
        .animation(.bouncy, value: selectedSportId)
        .onTapGesture { selectedSportId = sport.id }
    }
    
    private func makeSkeletonView() -> some View {
        ScrollView(.horizontal) {
            HStack(spacing: 12) {
                ForEach(0..<5) { _ in
                    ShimmerView()
                        .frame(width: 50, height: 50)
                        .clipShape(.rect(cornerRadius: 10))
                }
            }
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    SportsView(
        sports: .constant(nil),
        selectedSportId: .constant(nil)
    )
    .padding(16)
    .background(Color.primaryBackground)
}
