//
//  ChargingAlgorithm.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//


protocol ChargingAlgorithm {
    var name: String { get }
    
    func schedule(trucks: [Truck], chargers: [Charger], timeLimit: Double) -> ScheduleResult
}
