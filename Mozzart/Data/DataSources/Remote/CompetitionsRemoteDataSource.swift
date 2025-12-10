//
//  CompetitionsRemoteDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol CompetitionsRemoteDataSourcing {
    func fetchCompetitions() async throws -> [Competition]
}

final class CompetitionsRemoteDataSource {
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

extension CompetitionsRemoteDataSource: CompetitionsRemoteDataSourcing {
    func fetchCompetitions() async throws -> [Competition] {
        let (data, response) = try await executor.get(from: Endpoint.competitions.url(baseURL: baseURL))
        return try CompetitionsMapper.map(data, from: response)
    }
}
