//
//  MozzartApp.swift
//  Mozzart
//
//  Created by Petar Glusac on 10/12/25.
//

import SwiftUI

@main
struct MozzartApp: App {
    private let container = Container()
    
    var body: some Scene {
        WindowGroup {
            makeRootView()
        }
    }
    
    private func makeRootView() -> some View {
        UIComposer.dashboardComposedWith(
            sportsRepository: container.sportsRepository,
            competitionsRepository: container.competitionsRepository,
            matchesRepository: container.matchesRepository
        )
    }
}
