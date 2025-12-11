//
//  SportsRemoteDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol SportsRemoteDataSourcing {
    func fetch() async throws -> [Sport]
}

typealias SportsRemoteDataSource = RemoteDataSource<[Sport]>

extension SportsRemoteDataSource: SportsRemoteDataSourcing {
    convenience init(url: URL, executor: HTTPExecuting) {
        self.init(url: url, executor: executor, mapper: SportsMapper.map)
    }
}
