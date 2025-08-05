//
//  ChargerTests.swift
//  ChargerTests
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import XCTest
@testable import Charger

import XCTest

final class TruckSchedulerTests: XCTestCase {
    func testSchedule_allTrucksScheduledWithinTimeLimit() {
        let truck1 = Truck(name: "Truck 1", batteryCapacity: 100, currentCharge: 60) // 40 kWh needed
        let truck2 = Truck(name: "Truck 2", batteryCapacity: 80, currentCharge: 75)  // 20 kWh needed
        let truck3 = Truck(name: "Truck 3", batteryCapacity: 90, currentCharge: 66.6) // ~30 kWh needed
        
        let charger1 = Charger(name: "Charger 1", chargingRate: 10) // 10 kW
        let charger2 = Charger(name: "Charger 2", chargingRate: 20) // 20 kW
        
        let trucks = [truck1, truck2, truck3]
        let chargers = [charger1, charger2]
        let timeLimit = 3.0
        
        let scheduler = TruckScheduler()
        
        let result = scheduler.schedule(trucks: trucks, chargers: chargers, timeLimit: timeLimit)
        
        XCTAssertEqual(result.totalTrucks, 3)
        XCTAssertEqual(result.scheduledTrucks.count, 2)
        XCTAssertEqual(result.unscheduledTrucks.count, 1)
        XCTAssertEqual(result.algorithmUsed, "Greedy")
        
        for sessions in result.schedule.values {
            for session in sessions {
                XCTAssertLessThanOrEqual(session.endTime, timeLimit)
                XCTAssertGreaterThanOrEqual(session.startTime, 0.0)
            }
        }
    }
}
