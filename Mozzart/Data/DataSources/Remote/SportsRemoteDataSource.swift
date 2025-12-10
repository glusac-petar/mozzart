//
//  SportsRemoteDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol SportsRemoteDataSourcing {
    func fetchSports() async throws -> [Sport]
}

final class SportsRemoteDataSource {
    private let executor: HTTPExecuting
    private let baseURL: URL
    
    init(
        executor: HTTPExecuting,
        baseURL: URL
    ) {
        self.executor = executor
        self.baseURL = baseURL
    }
}

extension SportsRemoteDataSource: SportsRemoteDataSourcing {
    func fetchSports() async throws -> [Sport] {
        let (data, response) = try await executor.get(from: Endpoint.sports.url(baseURL: baseURL))
        return try SportsMapper.map(data, from: response)
    }
}
