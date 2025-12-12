//
//  FetchDashboardEventsUseCase.swift
//  Mozzart
//
//  Created by Petar Glusac on 12/12/25.
//

import Foundation

struct DashboardEvent {
    let type: `Type`
    let source: Source
    
    enum Source {
        case local
        case remote
    }
    
    enum `Type` {
        case sports([Sport])
        case competitions([Competition])
        case matches([Match])
    }
}

protocol FetchDashboardEventsUseCaseProtocol {
    func execute() -> AsyncStream<DashboardEvent>
}

struct FetchDashboardEventsUseCase {
    private let sportsRepository: SportsRepository
    private let competitionsRepository: CompetitionsRepository
    private let matchesRepository: MatchesRepository
    
    init(
        sportsRepository: SportsRepository,
        competitionsRepository: CompetitionsRepository,
        matchesRepository: MatchesRepository
    ) {
        self.sportsRepository = sportsRepository
        self.competitionsRepository = competitionsRepository
        self.matchesRepository = matchesRepository
    }
}

extension FetchDashboardEventsUseCase: FetchDashboardEventsUseCaseProtocol {
    func execute() -> AsyncStream<DashboardEvent> {
        AsyncStream { continuation in
            Task {
                await withTaskGroup(of: DashboardEvent.self) { group in
                    group.addTask {
                        let sports = try? await sportsRepository.fetchLocal()
                        return DashboardEvent(type: .sports(sports ?? []), source: .local)
                    }
                    group.addTask {
                        let competitions = try? await competitionsRepository.fetchLocal()
                        return DashboardEvent(type: .competitions(competitions ?? []), source: .local)
                    }
                    group.addTask {
                        let matches = try? await matchesRepository.fetchLocal()
                        return DashboardEvent(type: .matches(matches ?? []), source: .local)
                    }
                    
                    group.addTask {
                        let sports = try? await sportsRepository.fetchRemote()
                        return DashboardEvent(type: .sports(sports ?? []), source: .remote)
                    }
                    group.addTask {
                        let competitions = try? await competitionsRepository.fetchRemote()
                        return DashboardEvent(type: .competitions(competitions ?? []), source: .remote)
                    }
                    group.addTask {
                        let matches = try? await matchesRepository.fetchRemote()
                        return DashboardEvent(type: .matches(matches ?? []), source: .remote)
                    }
                    
                    for await event in group {
                        continuation.yield(event)
                    }
                }
                continuation.finish()
            }
        }
    }
}
