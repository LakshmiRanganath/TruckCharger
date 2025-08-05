//
//  ScheduleResult.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import Foundation

struct ScheduleResult {
    let schedule: [UUID: [ChargingSession]]
    let scheduledTrucks: Set<UUID>
    let unscheduledTrucks: [Truck]
    let totalTrucks: Int
    let chargerUtilization: [UUID: Double]
    let algorithmUsed: String
}
