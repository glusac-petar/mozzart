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
    let preMatchesTitle = "PREMATCH OFFER"
    
    @Published var allSports: [SportViewData]?
    @Published var selectedSportId: Int? {
        didSet {
            setAllLiveMatches()
            setAllPreMatches()
        }
    }
    
    @Published var allLiveMatches: [LiveMatchViewData]?
    
    @Published var allPreMatches: [PreMatchViewData]?
    @Published var selectedTimePeriod: PreMatchViewData.TimePeriod = .today {
        didSet { setAllPreMatches() }
    }
    
    private var allCompetitionsGroupedById: [Int:Competition]?
    private var allLiveMatchesGroupedBySport: [Int:[Match]]?
    private var allPreMatchesGroupedBySport: [Int:[Match]]?
    
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()
    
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
                guard let competitions = result.competitions, allCompetitionsGroupedById == nil else {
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
        updatePreMatches()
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
    
    private func updatePreMatches() {
        guard let allCompetitionsGroupedById, let preMatches = allPreMatches else { return }
        
        var updatedMatches: [PreMatchViewData] = []
        for var match in preMatches {
            guard let competition = allCompetitionsGroupedById[match.competitionId] else {
                continue
            }
            match.league = .init(
                name: competition.name,
                imageURL: competition.image
            )
            updatedMatches.append(match)
        }
        allPreMatches = updatedMatches
    }
}

extension SportsDashboardViewModel {
    func fetchMatches() async {
        for await result in fetchMatchesUseCase.execute() {
            switch result.source {
            case .local:
                guard let matches = result.matches, allLiveMatchesGroupedBySport == nil else {
                    return
                }
                group(matches)
                await displayMatches()
            case .remote:
                group(result.matches ?? [])
                await displayMatches()
            }
        }
    }
    
    private func group(_ matches: [Match]) {
        allLiveMatchesGroupedBySport = Dictionary(grouping: matches.filter { $0.isLive }, by: { $0.sportId } )
        allPreMatchesGroupedBySport = Dictionary(grouping: matches.filter { !$0.isLive }, by: { $0.sportId } )
    }
    
    @MainActor
    private func displayMatches() {
        setAllLiveMatches()
        setAllPreMatches()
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
    
    private func setAllPreMatches() {
        guard
            let selectedSportId,
            let matches = allPreMatchesGroupedBySport?[selectedSportId],
            !matches.isEmpty
        else {
            allPreMatches = []
            return
        }
        
        let filderedMatches = filter(matches: matches, by: selectedTimePeriod)
        
        var preMatches: [PreMatchViewData] = []
        for match in filderedMatches {
            let league = allCompetitionsGroupedById?[match.competitionId].map { PreMatchViewData.League(name: $0.name, imageURL: $0.image) }
            let scheduledAt = dateFormatter.string(from: match.scheduledAt)
            
            guard let preMatch = PreMatchViewData(match, league: league, scheduledAt: scheduledAt, period: selectedTimePeriod) else {
                continue
            }
            preMatches.append(preMatch)
        }
        allPreMatches = preMatches
    }
    
    private func filter(matches: [Match], by period: PreMatchViewData.TimePeriod) -> [Match] {
        // TODO: Implement filtering logic
        return Array(matches.prefix(Int.random(in: 0...5)))
    }
}
