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
    @Published var selectedSportId: Int? {
        didSet { setAllLiveMatches() }
    }
    
    @Published var allLiveMatches: [LiveMatchViewData]?
    
    private var allCompetitionsGroupedById: [Int:Competition]?
    private var allLiveMatchesGroupedBySport: [Int:[Match]]?
    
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

extension SportsDashboardViewModel {
    func fetchCompetitions() async {
        for await result in fetchCompetitionsUseCase.execute() {
            switch result.source {
            case .local:
                guard let competitions = result.competitions else {
                    return
                }
                group(competitions)
                await updateMatches()
            case .remote:
                guard let competitions = result.competitions else {
                    allCompetitionsGroupedById = nil
                    return
                }
                group(competitions)
                await updateMatches()
            }
        }
    }
    
    private func group(_ competitions: [Competition]) {
        allCompetitionsGroupedById = Dictionary(uniqueKeysWithValues: competitions.map { ($0.id, $0) })
    }
    
    @MainActor
    private func updateMatches() {
        updateLiveMatches()
    }
    
    private func updateLiveMatches() {
        guard let allCompetitionsGroupedById, let liveMatches = allLiveMatches else { return }
        
        var updatedMatches: [LiveMatchViewData] = []
        for var match in liveMatches {
            guard let competition = allCompetitionsGroupedById[match.competitionId] else {
                continue
            }
            match.league = .init(
                name: competition.name,
                imageURL: competition.image
            )
            updatedMatches.append(match)
        }
        allLiveMatches = updatedMatches
    }
}

extension SportsDashboardViewModel {
    func fetchMatches() async {
        for await result in fetchMatchesUseCase.execute() {
            switch result.source {
            case .local:
                guard let matches = result.matches else {
                    return
                }
                group(matches)
                await displayMatches()
            case .remote:
                guard let matches = result.matches else {
                    allLiveMatches = []
                    allLiveMatchesGroupedBySport = nil
                    return
                }
                group(matches)
                await displayMatches()
            }
        }
    }
    
    private func group(_ matches: [Match]) {
        allLiveMatchesGroupedBySport = Dictionary(grouping: matches.filter { $0.isLive }, by: { $0.sportId} )
    }
    
    @MainActor
    private func displayMatches() {
        setAllLiveMatches()
    }
    
    private func setAllLiveMatches() {
        guard
            let selectedSportId,
            let matches = allLiveMatchesGroupedBySport?[selectedSportId],
            !matches.isEmpty
        else {
            allLiveMatches = []
            return
        }
        
        var liveMatches: [LiveMatchViewData] = []
        for match in matches {
            let league = allCompetitionsGroupedById?[match.competitionId].map { LiveMatchViewData.League(name: $0.name, imageURL: $0.image) }
            guard let liveMatch = LiveMatchViewData(match, league: league) else {
                continue
            }
            liveMatches.append(liveMatch)
        }
        allLiveMatches = liveMatches
    }
}
