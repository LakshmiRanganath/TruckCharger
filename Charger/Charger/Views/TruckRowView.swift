//
//  TruckRowView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct TruckRowView: View {
    @Binding var truck: Truck
    let onDelete: () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                TextField("Truck Name", text: $truck.name)
                    .font(.headline)
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("Capacity")
                            .font(.caption)
                            .foregroundStyle(Color.secondary)
                        TextField("kWh", value: $truck.batteryCapacity, format: .number)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .frame(width: 80)
                    }
                    
                    VStack(alignment: .leading) {
                        Text("Current %")
                            .font(.caption)
                            .foregroundStyle(Color.secondary)
                        TextField("%", value: $truck.currentCharge, format: .number)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .frame(width: 80)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing) {
                        Text("Needs")
                            .font(.caption)
                            .foregroundStyle(Color.secondary)
                        Text("\(String(format: "%.1f", truck.energyNeeded)) kWh")
                            .font(.caption.bold())
                            .foregroundStyle(Color.blue)
                    }
                }
            }
            
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundStyle(Color.red)
            }
        }
        .padding(12)
        .background(Color.blue.opacity(0.5))
        .cornerRadius(8)
        .shadow(radius: 2)
    }
}
