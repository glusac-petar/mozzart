//
//  ShimmerView.swift
//  Mozzart
//
//  Created by Petar Glusac on 11/12/25.
//

import SwiftUI

struct ShimmerView: View {
    @State private var startPoint = UnitPoint(x: -1.8, y: -1.2)
    @State private var endPoint = UnitPoint(x: 0, y: -0.2)
    
    private var gradientColors = [
        Color(red: 41/255, green: 45/255, blue: 47/255),
        Color.white.opacity(0.2),
        Color(red: 41/255, green: 45/255, blue: 47/255)
    ]
    
    var body: some View {
        LinearGradient(
            colors: gradientColors,
            startPoint: startPoint,
            endPoint: endPoint
        )
        .onAppear {
            withAnimation(
                .easeInOut(duration: 1)
                .repeatForever(autoreverses: false)
            ) {
                startPoint = .init(x: 1, y: 1)
                endPoint = .init(x: 2.2, y: 2.2)
            }
        }
    }
}

#Preview {
    HStack(spacing: 10) {
        ForEach(0..<5) { _ in
            ShimmerView()
                .frame(width: 50, height: 50)
                .clipShape(.buttonBorder)
        }
    }
}
