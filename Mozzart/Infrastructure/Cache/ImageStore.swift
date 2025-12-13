//
//  ImageStore.swift
//  Mozzart
//
//  Created by Petar Glusac on 13/12/25.
//

import Foundation

protocol ImageStore {
    func insert(_ imageData: Data, url: URL) async throws
    func fetch(url: URL) async throws -> Data?
    func delete(url: URL) async throws
}
