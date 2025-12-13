//
//  SVGProvider.swift
//  Mozzart
//
//  Created by Petar Glusac on 13/12/25.
//

import Foundation

final class SVGProvider {
    private let store: ImageStore
    private let downloader: SVGDownloading
    
    init(
        store: ImageStore,
        downloader: SVGDownloading
    ) {
        self.store = store
        self.downloader = downloader
    }
}

extension SVGProvider: SVGProviding {
    func fetch(from url: URL) async -> Data? {
        if let cachedImage = try? await store.fetch(url: url) {
            return cachedImage
        }
        guard let data = await downloader.download(from: url) else {
            return nil
        }
        try? await store.insert(data, url: url)
        return data
    }
}
