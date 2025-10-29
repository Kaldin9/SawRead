//
//  MainTabs.swift
//  SawRead
//
//  Created by Князь on 25.06.2025.
//



//────────────────────────────────────────────────────────────
import SwiftUI

struct MainTabs: View {
    var body: some View {
        TabView {
            StatusListView(status: .planned)
                .tabItem { Label("В планах", systemImage: "clock") }

            StatusListView(status: .completed)
                .tabItem { Label("Завершено", systemImage: "checkmark.circle") }
        }
        .glassScreenBackground() // общий фон
    }
}
