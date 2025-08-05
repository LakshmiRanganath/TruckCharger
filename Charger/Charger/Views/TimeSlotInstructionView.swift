//
//  TimeSlot.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct TimeSlot {
    let time: String
    let actions: [(action: String, type: ActionType)]
}

enum ActionType {
    case start, complete
}

struct TimeSlotInstructionView: View {
    let timeSlot: TimeSlot
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(timeSlot.time)
                .font(.headline)
                .foregroundStyle(Color.blue)
            
            ForEach(Array(timeSlot.actions.enumerated()), id: \.offset) { index, actionItem in
                HStack {
                    Image(systemName: actionItem.type == .start ? "play.fill" : "checkmark.circle.fill")
                        .foregroundStyle(actionItem.type == .start ? Color.green : Color.blue)
                    
                    Text(actionItem.action)
                        .font(.subheadline)
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(8)
    }
}
