//
//  StatusCardView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct StatusCardView: View {
    let result: ScheduleResult
    
    var body: some View {
        let efficiency = Double(result.scheduledTrucks.count) / Double(result.totalTrucks) * 100
        let status = efficiency >= 90 ? "Excellent" : efficiency >= 70 ? "Good" : "Needs Attention"
        let statusColor: Color = efficiency >= 90 ? .green : efficiency >= 70 ? .orange : .red
        
        VStack(spacing: 12) {
            HStack {
                Text("Schedule Status")
                    .font(.headline)
                Spacer()
                Text(status)
                    .font(.subheadline.bold())
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(statusColor.opacity(0.2))
                    .foregroundStyle(statusColor)
                    .cornerRadius(8)
            }
            
            HStack {
                VStack {
                    Text("\(result.scheduledTrucks.count)")
                        .font(.title.bold())
                        .foregroundStyle(Color.green)
                    Text("Scheduled")
                        .font(.caption)
                }
                
                Spacer()
                
                VStack {
                    Text("\(result.unscheduledTrucks.count)")
                        .font(.title.bold())
                        .foregroundStyle(Color.red)
                    Text("Unscheduled")
                        .font(.caption)
                }
                
                Spacer()
                
                VStack {
                    Text("\(String(format: "%.0f", efficiency))%")
                        .font(.title.bold())
                        .foregroundStyle(Color.blue)
                    Text("Efficiency")
                        .font(.caption)
                }
            }
        }
        .padding()
        .background(Color.blue.opacity(0.05))
        .cornerRadius(12)
    }
}
