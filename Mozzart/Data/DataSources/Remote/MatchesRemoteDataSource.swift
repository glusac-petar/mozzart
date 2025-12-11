//
//  MatchesRemoteDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol MatchesRemoteDataSourcing {
    func fetch() async throws -> [Match]
}

typealias MatchesRemoteDataSource = RemoteDataSource<[Match]>

extension MatchesRemoteDataSource: MatchesRemoteDataSourcing {
    convenience init(url: URL, executor: HTTPExecuting) {
        self.init(url: url, executor: executor, mapper: MatchesMapper.map)
    }
}
