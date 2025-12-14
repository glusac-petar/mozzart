//
//  SportsDashboardViewModel.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

final class SportsDashboardViewModel: ObservableObject {
    private let fetchDashboardEventsUseCase: FetchDashboardEventsUseCaseProtocol
    private let calendar: Calendar
    private let currentDate: () -> Date
    
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter
    }()
    
    let liveMatchesTitle = "LIVE MATCHSE"
    let preMatchesTitle = "PREMATCH OFFER"
    
    @Published var sports: [SportViewData]?
    @Published var liveMatches: [LiveMatchViewData]?
    @Published var preMatches: [PreMatchViewData]?
    @Published var isPreMatchesComponentVisible: Bool = true
    
    @Published var selectedSportId: Int = 1 {
        didSet { updateVisibleMatches() }
    }
    @Published var selectedPeriod: TimePeriod = .today {
        didSet { updateVisisblePrematches() }
    }
    
    private var competitionsGroupedById: [Int:Competition]?
    private var liveMatchesGroupedBySportId: [Int:[Match]]?
    private var preMatchesGroupedBySportId: [Int:[Match]]? {
        didSet {
            isPreMatchesComponentVisible = preMatchesGroupedBySportId?.isEmpty == false
        }
    }
    
    init(
        fetchDashboardEventsUseCase: FetchDashboardEventsUseCaseProtocol,
        calendar: Calendar = .current,
        currentDate: @escaping () -> Date = Date.init
    ) {
        self.fetchDashboardEventsUseCase = fetchDashboardEventsUseCase
        self.calendar = calendar
        self.currentDate = currentDate
    }
}

extension SportsDashboardViewModel {
    func fetchDashboardEvents() async {
        for await event in fetchDashboardEventsUseCase.execute() {
            await handle(event)
        }
    }
    
    @MainActor
    private func handle(_ event: DashboardEvent) {
        switch event.type {
        case let .sports(newSports):
            guard (event.source == .local && !newSports.isEmpty) || event.source == .remote else {
                return
            }
            sports = newSports.map(SportViewData.init)
            selectedSportId = newSports.first?.id ?? 1
        case let .competitions(newCompetitions):
            guard (event.source == .local && !newCompetitions.isEmpty) || event.source == .remote else {
                return
            }
            competitionsGroupedById = Dictionary(uniqueKeysWithValues: newCompetitions.map { ($0.id, $0) })
        case let .matches(newMatches):
            guard (event.source == .local && !newMatches.isEmpty) || event.source == .remote else {
                return
            }
            liveMatchesGroupedBySportId = Dictionary(grouping: newMatches.filter { $0.isLive }, by: { $0.sportId } )
            preMatchesGroupedBySportId = Dictionary(grouping: newMatches.filter { !$0.isLive }, by: { $0.sportId } )
        }
        updateVisibleMatches()
    }
    
    private func updateVisibleMatches() {
        updateVisisbleLiveMatches()
        updateVisisblePrematches()
    }
    
    private func updateVisisbleLiveMatches() {
        liveMatches = liveMatchesGroupedBySportId?[selectedSportId]?
            .compactMap { match in
                let league = competitionsGroupedById?[match.sportId].map { LiveMatchViewData.League(name: $0.name, imageURL: $0.image) }
                return LiveMatchViewData(match, league: league)
            } ?? []
    }
    
    private func updateVisisblePrematches() {
        preMatches = preMatchesGroupedBySportId?[selectedSportId]?
            .filter {
                $0.scheduledAt.isDateInPeriod(selectedPeriod, currentDate: currentDate(), calendar: calendar)
            }
            .map {
                let league = competitionsGroupedById?[$0.sportId].map { PreMatchViewData.League(name: $0.name, imageURL: $0.image) }
                let scheduledAt = dateFormatter.string(from: $0.scheduledAt)
                return PreMatchViewData($0, league: league, scheduledAt: scheduledAt, period: selectedPeriod)
            } ?? []
    }
}
