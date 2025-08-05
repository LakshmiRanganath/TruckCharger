//
//  SchedulingUtilities.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//
import Foundation

struct SchedulingUtilities {
    static func generateInsights(trucks: [Truck], chargers: [Charger], timeLimit: Double,
                                scheduledCount: Int, chargerEndTimes: [UUID: Double],
                                unscheduledTrucks: [Truck], warnings: inout [String], 
                                recommendations: inout [String]) {
        
        if scheduledCount < trucks.count * 80 / 100 {
            warnings.append("Only \(scheduledCount)/\(trucks.count) trucks can be fully charged")
        }
        
        if !unscheduledTrucks.isEmpty {
            let totalUnscheduledEnergy = unscheduledTrucks.reduce(0) { $0 + $1.energyNeeded }
            let maxChargingRate = chargers.map { $0.chargingRate }.max() ?? 1.0
            let additionalTimeNeeded = totalUnscheduledEnergy / maxChargingRate
            recommendations.append("Extend time by \(String(format: "%.1f", additionalTimeNeeded))h to charge all trucks")
        }
        
        if chargers.count < trucks.count / 3 {
            recommendations.append("Consider adding more chargers")
        }
        
        // Check for underutilized chargers
        let avgUtilization = chargerEndTimes.values.reduce(0, +) / Double(chargerEndTimes.count) / timeLimit * 100
        if avgUtilization < 50 {
            recommendations.append("Average charger utilization is low (\(String(format: "%.0f", avgUtilization))%)")
        }
    }
}
