//
//  TruckScheduler.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

class TruckScheduler: ObservableObject {
    @Published var selectedAlgorithm: ChargingAlgorithm
    
    let availableAlgorithms: [ChargingAlgorithm] = [
        Greedy()
    ]
    
    init() {
        self.selectedAlgorithm = availableAlgorithms[0]
    }
    
    func setAlgorithm(_ algorithm: ChargingAlgorithm) {
        selectedAlgorithm = algorithm
    }
    
    func schedule(trucks: [Truck], chargers: [Charger], timeLimit: Double) -> ScheduleResult {
        return selectedAlgorithm.schedule(trucks: trucks, chargers: chargers, timeLimit: timeLimit)
    }
    
    func compareAlgorithms(trucks: [Truck], chargers: [Charger], timeLimit: Double) -> [ScheduleResult] {
        return availableAlgorithms.map { algorithm in
            algorithm.schedule(trucks: trucks, chargers: chargers, timeLimit: timeLimit)
        }
    }
}
