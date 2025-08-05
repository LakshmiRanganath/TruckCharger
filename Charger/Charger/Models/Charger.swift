//
//  Charger.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import Foundation

struct Charger: Identifiable, Codable {
    let id = UUID()
    var name: String
    var chargingRate: Double // in kW
}
