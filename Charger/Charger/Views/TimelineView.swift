//
//  TimelineView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//


import SwiftUI

struct TimelineView: View {
    let result: ScheduleResult
    let chargers: [Charger]
    
    var body: some View {
        LazyVStack(spacing: 16) {
            ForEach(chargers) { charger in
                ChargerTimelineView(charger: charger, sessions: result.schedule[charger.id] ?? [],
                                  utilization: result.chargerUtilization[charger.id] ?? 0)
            }
        }
        .padding()
    }
}
