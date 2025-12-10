//
//  HTTPExecutor.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

protocol HTTPExecuting {
    func get(from url: URL) async throws -> (Data, HTTPURLResponse)
}

final class HTTPExecutor {
    private let session: URLSession
    
    init(session: URLSession) {
        self.session = session
    }
}

extension HTTPExecutor: HTTPExecuting {
    func get(from url: URL) async throws -> (Data, HTTPURLResponse) {
        let (data, response) = try await session.data(from: url)
        
        guard let response = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        return (data, response)
    }
}
