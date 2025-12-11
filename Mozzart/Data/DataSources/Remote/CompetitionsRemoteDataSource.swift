//
//  CompetitionsRemoteDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol CompetitionsRemoteDataSourcing {
    func fetch() async throws -> [Competition]
}

typealias CompetitionsRemoteDataSource = RemoteDataSource<[Competition]>

extension CompetitionsRemoteDataSource: CompetitionsRemoteDataSourcing {
    convenience init(url: URL, executor: HTTPExecuting) {
        self.init(url: url, executor: executor, mapper: CompetitionsMapper.map)
    }
}
