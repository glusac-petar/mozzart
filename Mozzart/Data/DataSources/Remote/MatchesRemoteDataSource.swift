//
//  MatchesRemoteDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol MatchesRemoteDataSourcing {
    func fetchMatches() async throws -> [Match]
}

final class MatchesRemoteDataSource {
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

extension MatchesRemoteDataSource: MatchesRemoteDataSourcing {
    func fetchMatches() async throws -> [Match] {
        let (data, response) = try await executor.get(from: Endpoint.matches.url(baseURL: baseURL))
        return try MatchesMapper.map(data, from: response)
    }
}
