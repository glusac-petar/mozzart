//
//  Date+TimePeriod.swift
//  Mozzart
//
//  Created by Petar Glusac on 14/12/25.
//

import Foundation

extension Date {
    func isDateInPeriod(
        _ period: TimePeriod,
        currentDate: Date = .init(),
        calendar: Calendar = .current
    ) -> Bool {
        switch period {
        case .today:
            return calendar.isDate(self, inSameDayAs: currentDate)
            
        case .tomorrow:
            guard let tomorrow = calendar.date(byAdding: .day, value: 1, to: currentDate) else {
                return false
            }
            return calendar.isDate(self, inSameDayAs: tomorrow)
            
        case .thisWeek:
            return calendar.isDate(self, equalTo: currentDate, toGranularity: .weekOfYear)
            
        case .nextWeek:
            guard let nextWeek = calendar.date(byAdding: .weekOfYear, value: 1, to: currentDate) else {
                return false
            }
            return calendar.isDate(self, equalTo: nextWeek, toGranularity: .weekOfYear)
        }
    }
}
