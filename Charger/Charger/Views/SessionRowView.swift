//
//  SessionRowView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct SessionRowView: View {
    let session: ChargingSession
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(session.truck.name)
                    .font(.subheadline.bold())
                Text("\(session.startTimeFormatted) → \(session.endTimeFormatted)")
                    .font(.caption)
                    .foregroundStyle(Color.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                Text(session.durationFormatted)
                    .font(.caption.bold())
                    .foregroundStyle(Color.blue)
                Text("\(String(format: "%.1f", session.truck.energyNeeded)) kWh")
                    .font(.caption)
                    .foregroundStyle(Color.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
