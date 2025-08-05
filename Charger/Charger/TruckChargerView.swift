//
//  ContentView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct TruckChargerView: View {
    @StateObject private var scheduler = TruckScheduler()
    @State private var trucks: [Truck] = [
        Truck(name: "T1", batteryCapacity: 150, currentCharge: 80),
        Truck(name: "T2", batteryCapacity: 60, currentCharge: 20),
        Truck(name: "T3", batteryCapacity: 190, currentCharge: 5),
        Truck(name: "T4", batteryCapacity: 50, currentCharge: 70)
    ]
    
    @State private var chargers: [Charger] = [
        Charger(name: "C1", chargingRate: 80),
        Charger(name: "C2", chargingRate: 55),
        Charger(name: "C3", chargingRate: 25)
    ]
    
    @State private var timeLimit: Double = 8.0
    @State private var scheduleResult: ScheduleResult?
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationView {
            VStack {
                VStack(spacing: 16) {
                    if let result = scheduleResult {
                        HStack {
                            VStack {
                                Text("\(result.scheduledTrucks.count)")
                                    .font(.title.bold())
                                    .foregroundStyle(Color.green)
                                Text("Scheduled")
                                    .font(.caption)
                                    .foregroundStyle(Color.secondary)
                            }
                            
                            Spacer()
                            
                            VStack {
                                Text("\(result.unscheduledTrucks.count)")
                                    .font(.title.bold())
                                    .foregroundStyle(Color.red)
                                Text("Unscheduled")
                                    .font(.caption)
                                    .foregroundStyle(Color.secondary)
                            }
                            
                            Spacer()
                            
                            VStack {
                                Text("\(String(format: "%.0f", Double(result.scheduledTrucks.count) / Double(result.totalTrucks) * 100))%")
                                    .font(.title.bold())
                                    .foregroundStyle(Color.blue)
                                Text("Efficiency")
                                    .font(.caption)
                                    .foregroundStyle(Color.secondary)
                            }
                        }
                        .padding([.bottom, .leading, .trailing], 16)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                    }
                }
                .padding([.bottom, .leading, .trailing], 16)
                TabView(selection: $selectedTab) {
                    SetupView(trucks: $trucks, chargers: $chargers, timeLimit: $timeLimit, runScheduler: runScheduler)
                        .tabItem {
                            Image(systemName: "gearshape.fill")
                            Text("Setup")
                        }
                        .tag(0)
                    
                    if let result = scheduleResult {
                        ScheduleView(result: result, trucks: trucks, chargers: chargers)
                            .tabItem {
                                Image(systemName: "calendar")
                                Text("Schedule")
                            }
                            .tag(1)
                    }
                }
            }
            .navigationTitle("Charging Scheduler")
        }
    }
    
    private func runScheduler() {
        let result = scheduler.schedule(trucks: trucks, chargers: chargers, timeLimit: timeLimit)
        scheduleResult = result
        selectedTab = 1
    }
}

#Preview {
    TruckChargerView()
}
