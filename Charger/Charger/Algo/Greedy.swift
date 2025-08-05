//
//  BestFitAlgorithm.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//


//
//  BestFitAlgorithm.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import Foundation

struct Greedy: ChargingAlgorithm {
    let name = "Greedy"
    
    func schedule(trucks: [Truck], chargers: [Charger], timeLimit: Double) -> ScheduleResult {
        // Sort trucks by energy needed (descending)
        let sortedTrucks = trucks.sorted { $0.energyNeeded > $1.energyNeeded }
        
        var schedule: [UUID: [ChargingSession]] = [:]
        var chargerEndTimes: [UUID: Double] = [:]
        var scheduledTrucks: Set<UUID> = []
        var unscheduledTrucks: [Truck] = []
        var totalEnergyDelivered: Double = 0
        var warnings: [String] = []
        var recommendations: [String] = []
        
        // Initialize chargers
        for charger in chargers {
            schedule[charger.id] = []
            chargerEndTimes[charger.id] = 0.0
        }
        
        // For each truck, find the charger that will finish earliest
        for truck in sortedTrucks {
            var bestCharger: Charger?
            var earliestFinishTime = Double.infinity
            
            for charger in chargers {
                let chargingTime = truck.chargingTime(with: charger)
                let startTime = chargerEndTimes[charger.id] ?? 0.0
                let finishTime = startTime + chargingTime
                
                if finishTime <= timeLimit && finishTime < earliestFinishTime {
                    bestCharger = charger
                    earliestFinishTime = finishTime
                }
            }
            
            if let charger = bestCharger {
                let chargingTime = truck.chargingTime(with: charger)
                let startTime = chargerEndTimes[charger.id] ?? 0.0
                
                let session = ChargingSession(
                    truck: truck,
                    charger: charger,
                    startTime: startTime,
                    endTime: startTime + chargingTime
                )
                
                schedule[charger.id]?.append(session)
                chargerEndTimes[charger.id] = startTime + chargingTime
                scheduledTrucks.insert(truck.id)
                totalEnergyDelivered += truck.energyNeeded
            } else {
                unscheduledTrucks.append(truck)
            }
        }
        
        // Generate insights
        SchedulingUtilities.generateInsights(trucks: trucks, chargers: chargers, timeLimit: timeLimit,
                        scheduledCount: scheduledTrucks.count, chargerEndTimes: chargerEndTimes,
                        unscheduledTrucks: unscheduledTrucks, warnings: &warnings, 
                        recommendations: &recommendations)
        
        // Calculate utilization
        let utilization = chargers.reduce(into: [UUID: Double]()) { result, charger in
            result[charger.id] = min((chargerEndTimes[charger.id] ?? 0.0) / timeLimit * 100, 100.0)
        }
        
        return ScheduleResult(
            schedule: schedule,
            scheduledTrucks: scheduledTrucks,
            unscheduledTrucks: unscheduledTrucks,
            totalTrucks: trucks.count,
            chargerUtilization: utilization,
            algorithmUsed: name
        )
    }
}
