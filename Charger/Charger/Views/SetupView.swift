//
//  SetupView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct SetupView: View {
    @Binding var trucks: [Truck]
    @Binding var chargers: [Charger]
    @Binding var timeLimit: Double
    var runScheduler: () -> Void
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Time Limit Section
                VStack(alignment: .leading, spacing: 12) {
                    Text("Time Limit")
                        .font(.headline)
                    
                    HStack {
                        Slider(value: $timeLimit, in: 1...24, step: 0.5) {
                            Text("Time Limit")
                        }
                        Text("\(String(format: "%.1f", timeLimit))h")
                            .font(.title2.bold())
                            .foregroundStyle(Color.blue)
                            .frame(width: 60)
                    }
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(12)
                
                // Trucks Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Trucks")
                            .font(.headline)
                        Spacer()
                        Button(action: addTruck) {
                            Image(systemName: "plus.circle.fill")
                                .foregroundStyle(Color.green)
                        }
                    }
                    
                    LazyVStack(spacing: 8) {
                        ForEach(Array(trucks.enumerated()), id: \.element.id) { index, truck in
                            TruckRowView(truck: $trucks[index], onDelete: {
                                trucks.remove(at: index)
                            })
                        }
                    }
                }
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(12)
                
                // Chargers Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Chargers")
                            .font(.headline)
                        Spacer()
                        Button(action: addCharger) {
                            Image(systemName: "plus.circle.fill")
                                .foregroundStyle(Color.orange)
                        }
                    }
                    
                    LazyVStack(spacing: 8) {
                        ForEach(Array(chargers.enumerated()), id: \.element.id) { index, charger in
                            ChargerRowView(charger: $chargers[index], onDelete: {
                                chargers.remove(at: index)
                            })
                        }
                    }
                }
                .padding()
                .background(Color.orange.opacity(0.1))
                .cornerRadius(12)
            }
            .padding()
            
            Button(action: runScheduler) {
                Label("Generate Schedule", systemImage: "bolt.fill")
                    .font(.headline)
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .disabled(trucks.isEmpty || chargers.isEmpty)
            .padding(.bottom, 24)
        }
    }
    
    private func addTruck() {
        trucks.append(Truck(name: "T\(String(format: "%d", trucks.count + 1))",
                           batteryCapacity: 100, currentCharge: 20))
    }
    
    private func addCharger() {
        chargers.append(Charger(name: "C\(chargers.count + 1)", chargingRate: 35))
    }
}
