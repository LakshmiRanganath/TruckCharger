//
//  ScheduleView.swift
//  Charger
//
//  Created by Lakshmi Ranganatha Hema on 05/08/25.
//

import SwiftUI

struct ScheduleView: View {
    let result: ScheduleResult
    let trucks: [Truck]
    let chargers: [Charger]
    @State private var selectedView = 0
    
    var body: some View {
        VStack {
            Picker("View", selection: $selectedView) {
                Text("Timeline").tag(0)
                Text("Instructions").tag(1)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            ScrollView {
                switch selectedView {
                case 0:
                    TimelineView(result: result, chargers: chargers)
                case 1:
                    InstructionsView(result: result, chargers: chargers)
                default:
                    EmptyView()
                }
            }
        }
    }
}
