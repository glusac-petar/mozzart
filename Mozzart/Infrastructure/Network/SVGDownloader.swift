//
//  SVGDownloader.swift
//  Mozzart
//
//  Created by Petar Glusac on 13/12/25.
//

import Foundation
import SwiftDraw

protocol SVGDownloading {
    func download(from url: URL) async -> Data?
}

final class SVGDownloader: SVGDownloading {
    func download(from url: URL) async -> Data? {
        let svg = SVG(fileURL: url)
        return try? svg?.pngData()
    }
}
