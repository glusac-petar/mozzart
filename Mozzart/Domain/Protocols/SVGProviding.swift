//
//  SVGProviding.swift
//  Mozzart
//
//  Created by Petar Glusac on 13/12/25.
//

import Foundation

protocol SVGProviding {
    func fetch(from url: URL) async -> Data?
}
