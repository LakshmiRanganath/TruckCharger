//
//  ChargerRowView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct ChargerRowView: View {
    @Binding var charger: Charger
    let onDelete: () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                TextField("Charger Name", text: $charger.name)
                    .font(.headline)
                
                HStack {
                    VStack(alignment: .leading) {
                        Text("Charging Rate")
                            .font(.caption)
                            .foregroundStyle(Color.secondary)
                        TextField("kW", value: $charger.chargingRate, format: .number)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .frame(width: 100)
                    }
                    
                    Spacer()
                }
            }
            
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundStyle(Color.red)
            }
        }
        .padding(12)
        .background(Color.green.opacity(0.5))
        .cornerRadius(8)
        .shadow(radius: 2)
    }
}
