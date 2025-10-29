//
//  WatchStatus.swift
//  SawRead
//
//

import Foundation
import SwiftData      // ← нужен для MediaItem ниже

/// Жизненный статус записи
enum WatchStatus: String, CaseIterable, Identifiable, Codable {
    case planned     = "В плане"
    case inProgress  = "В процессе"
    case completed   = "Завершено"

    var id: Self { self }
}
