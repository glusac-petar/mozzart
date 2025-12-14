//
//  TimePeriod.swift
//  Mozzart
//
//  Created by Petar Glusac on 14/12/25.
//

import Foundation

enum TimePeriod: CaseIterable {
    case today
    case tomorrow
    case thisWeek
    case nextWeek
    
    var name: String {
        switch self {
        case .today:
            return "Today"
        case .tomorrow:
            return "Tomorrow"
        case .thisWeek:
            return "This week"
        case .nextWeek:
            return "Next week"
        }
    }
}
