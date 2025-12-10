//
//  RemoteDataSource.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

final class RemoteDataSource<Resource> {
    private let url: URL
    private let mapper: Mapper
    private let executor: HTTPExecuting
    
    typealias Mapper = (Data, HTTPURLResponse) throws -> Resource
    
    init(url: URL, executor: HTTPExecuting, mapper: @escaping Mapper) {
        self.url = url
        self.executor = executor
        self.mapper = mapper
    }
}

extension RemoteDataSource {
    func fetch() async throws -> Resource {
        let (data, response) = try await executor.get(from: url)
        return try mapper(data, response)
    }
}
