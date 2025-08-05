//
//  InstructionsView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct InstructionsView: View {
    let result: ScheduleResult
    let chargers: [Charger]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Step-by-Step Instructions")
                .font(.title2.bold())
                .padding(.horizontal)
            
            LazyVStack(spacing: 12) {
                ForEach(generateTimeSlots(), id: \.time) { slot in
                    TimeSlotInstructionView(timeSlot: slot)
                }
            }
            .padding(.horizontal)
            
            if !result.unscheduledTrucks.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Trucks Not Scheduled")
                        .font(.headline)
                        .foregroundStyle(Color.red)
                    
                    ForEach(result.unscheduledTrucks, id: \.id) { truck in
                        Text("• \(truck.name) (needs \(String(format: "%.1f", truck.energyNeeded)) kWh)")
                            .font(.subheadline)
                    }
                }
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
    }
    
    private func generateTimeSlots() -> [TimeSlot] {
        var allActions: [(time: Double, action: String, type: ActionType)] = []
        
        for sessions in result.schedule.values {
            for session in sessions {
                allActions.append((time: session.startTime, 
                                 action: "START charging \(session.truck.name) on \(session.charger.name)", 
                                 type: .start))
                allActions.append((time: session.endTime, 
                                 action: "COMPLETE charging \(session.truck.name) on \(session.charger.name)", 
                                 type: .complete))
            }
        }
        
        allActions.sort { $0.time < $1.time }
        
        var timeSlots: [TimeSlot] = []
        var currentTime: Double = -1
        var currentActions: [(action: String, type: ActionType)] = []
        
        for actionItem in allActions {
            if actionItem.time != currentTime {
                if !currentActions.isEmpty {
                    timeSlots.append(TimeSlot(time: formatTime(currentTime), actions: currentActions))
                }
                currentTime = actionItem.time
                currentActions = []
            }
            currentActions.append((action: actionItem.action, type: actionItem.type))
        }
        
        if !currentActions.isEmpty {
            timeSlots.append(TimeSlot(time: formatTime(currentTime), actions: currentActions))
        }
        
        return timeSlots
    }
    
    private func formatTime(_ hours: Double) -> String {
        let totalMinutes = Int(hours * 60)
        let displayHours = totalMinutes / 60
        let displayMinutes = totalMinutes % 60
        return String(format: "%02d:%02d", displayHours, displayMinutes)
    }
}
