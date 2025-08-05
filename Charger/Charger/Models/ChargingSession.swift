//
//  ChargingSession.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import Foundation

struct ChargingSession: Identifiable {
    let id = UUID()
    let truck: Truck
    let charger: Charger
    let startTime: Double
    let endTime: Double
    
    var chargingTime: Double {
        return endTime - startTime
    }
    
    var startTimeFormatted: String {
        return formatTime(startTime)
    }
    
    var endTimeFormatted: String {
        return formatTime(endTime)
    }
    
    var durationFormatted: String {
        return formatDuration(chargingTime)
    }
    
    private func formatTime(_ hours: Double) -> String {
        let totalMinutes = Int(hours * 60)
        let displayHours = totalMinutes / 60
        let displayMinutes = totalMinutes % 60
        return String(format: "%02d:%02d", displayHours, displayMinutes)
    }
    
    private func formatDuration(_ hours: Double) -> String {
        let totalMinutes = Int(hours * 60)
        let displayHours = totalMinutes / 60
        let displayMinutes = totalMinutes % 60
        
        if displayHours == 0 {
            return "\(displayMinutes)m"
        } else if displayMinutes == 0 {
            return "\(displayHours)h"
        } else {
            return "\(displayHours)h \(displayMinutes)m"
        }
    }
}
