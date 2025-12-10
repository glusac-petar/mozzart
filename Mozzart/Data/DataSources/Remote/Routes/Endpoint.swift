//
//  Endpoint.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import Foundation

enum Endpoint {
    case sports
    case competitions
    case matches
    
    func url(baseURL: URL) -> URL {
        switch self {
        case .sports:
            return baseURL.appendingPathComponent("/sports")
        case .competitions:
            return baseURL.appendingPathComponent("/competitions")
        case .matches:
            return baseURL.appendingPathComponent("/matches")
        }
    }
}
