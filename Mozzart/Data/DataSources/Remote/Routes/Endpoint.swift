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
            baseURL.appendingPathComponent("/sports")
        case .competitions:
            baseURL.appendingPathComponent("/competitions")
        case .matches:
            baseURL.appendingPathComponent("/matches")
        }
    }
}
