//
//  SawReadApp.swift
//  SawRead
//
//  Created by Князь on 22.05.2025.
//

import SwiftUI
import SwiftData

@main
struct SawAndReadApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabs()
                .modelContainer(for: MediaItem.self) // подключаем SwiftData
        }
    }
}
