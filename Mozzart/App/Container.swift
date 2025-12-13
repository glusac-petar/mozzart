//
//  Container.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import Foundation

final class Container {
    private lazy var baseURL = URL(string: "https://take-home-api-7m87.onrender.com/api/")!
    
    private lazy var executor: HTTPExecuting = HTTPExecutor(session: .init(configuration: .ephemeral))
    fileprivate static let svgDownloader: SVGDownloading = SVGDownloader()
    fileprivate static let store: SportsStore & CompetitionsStore & MatchesStore & ImageStore = {
        do {
            return try SwiftDataStore(
                storeURL: FileManager
                    .default
                    .urls(for: .documentDirectory, in: .userDomainMask)
                    .first!
                    .appending(path: "mozzart.sqlite")
            )
        }
        catch {
            assertionFailure("Failed to instantiate SwiftData store with error: \(error.localizedDescription)")
            return InMemoryStore()
        }
    }()
    
    private(set) lazy var sportsRepository: SportsRepository = DefaultSportsRepository(
        remote: SportsRemoteDataSource(
            url: Endpoint.sports.url(baseURL: baseURL),
            executor: executor
        ),
        local: SportsLocalDataSource(store: Container.store)
    )
    private(set) lazy var competitionsRepository: CompetitionsRepository = DefaultCompetitionsRepository(
        remote: CompetitionsRemoteDataSource(
            url: Endpoint.competitions.url(baseURL: baseURL),
            executor: executor
        ),
        local: CompetitionsLocalDataSource(store: Container.store)
    )
    private(set) lazy var matchesRepository: MatchesRepository = DefaultMatchesRepository(
        remote: MatchesRemoteDataSource(
            url: Endpoint.matches.url(baseURL: baseURL),
            executor: executor
        ),
        local: MatchesLocalDataSource(store: Container.store)
    )
}

extension SVGProvider {
    static let shared = SVGProvider(
        store: Container.store,
        downloader: Container.svgDownloader
    )
}
