//
//  SVGView.swift
//  Mozzart
//
//  Created by Petar Glusac on 13/12/25.
//

import SwiftUI

struct SVGView: View {
    private let url: URL
    private let svgProvider: SVGProviding
    @State private var uiImage: UIImage?
    
    init(
        url: URL,
        svgProvider: SVGProviding = SVGProvider.shared
    ) {
        self.url = url
        self.svgProvider = svgProvider
    }
    
    var body: some View {
        Group {
            if let uiImage {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
            }
        }
        .task {
            guard let data = await svgProvider.fetch(from: url) else {
                return
            }
            uiImage = UIImage(data: data)
        }
    }
}
