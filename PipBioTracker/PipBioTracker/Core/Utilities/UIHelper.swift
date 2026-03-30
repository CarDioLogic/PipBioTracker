//
//  UIHelper.swift
//  PipBioTracker
//
//  Created by Joao.Silva.1m on 2026-03-07.
//

import Foundation

//shows how long has passed since date
func timeAgo(year: Int, month: Int, day: Int) -> String {
    
    var components = DateComponents()
    components.year = year
    components.month = month
    components.day = day
    
    let calendar = Calendar.current
    
    guard let date = calendar.date(from: components) else {
        return "Invalid date"
    }
    
    let formatter = RelativeDateTimeFormatter()
    formatter.unitsStyle = .full
    
    return formatter.localizedString(for: date, relativeTo: Date())
}

func formattedObservationDate(
    year: Int,
    month: Int,
    day: Int
) -> String {
    var components = DateComponents()
    components.year = year
    components.month = month
    components.day = day

    let calendar = Calendar.current

    guard let date = calendar.date(from: components) else {
        return "\(year)-\(month)-\(day)"
    }

    let formatter = DateFormatter()
    formatter.dateStyle = .long
    formatter.timeStyle = .none

    return formatter.string(from: date)
}
