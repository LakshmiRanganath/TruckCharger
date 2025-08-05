//
//  Truck.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import Foundation

struct Truck: Identifiable, Codable {
    var id = UUID()
    var name: String
    var batteryCapacity: Double // in kWh
    var currentCharge: Double   // percentage (0-100)
    
    var energyNeeded: Double {
        return batteryCapacity * (100 - currentCharge) / 100
    }
    
    func chargingTime(with charger: Charger) -> Double {
        return energyNeeded / charger.chargingRate
    }
}
