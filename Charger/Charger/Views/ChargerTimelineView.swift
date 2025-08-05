//
//  ChargerTimelineView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct ChargerTimelineView: View {
    let charger: Charger
    let sessions: [ChargingSession]
    let utilization: Double
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(charger.name)
                    .font(.headline)
                Spacer()
                Text("\(String(format: "%.0f", utilization))% utilized")
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(utilizationColor.opacity(0.2))
                    .foregroundStyle(utilizationColor)
                    .cornerRadius(8)
            }
            
            if sessions.isEmpty {
                Text("No trucks assigned")
                    .font(.caption)
                    .foregroundStyle(Color.secondary)
                    .italic()
            } else {
                LazyVStack(spacing: 4) {
                    ForEach(sessions) { session in
                        SessionRowView(session: session)
                    }
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(12)
    }
    
    private var utilizationColor: Color {
        if utilization >= 80 { return .red }
        if utilization >= 50 { return .orange }
        return .green
    }
}
