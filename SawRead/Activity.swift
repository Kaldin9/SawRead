//
//  Activity.swift
//  SawRead
//
//  Created by Князь on 25.06.2025.
//


import Foundation
import SwiftData



// ───────────── 2. Activity без вложенных enum’ов  ──────
// Activity.swift
enum Activity: String, CaseIterable, Identifiable, Codable {
    case watch  = "Смотрю"   // фильмы / сериалы
    case read   = "Читаю"    // книги / манга
    case all    = "Все"      // только для UI-фильтра

    var id: Self { self }

    /// SF-Symbol для иконки в списке
    var icon: String {
        switch self {
        case .watch: "film"
        case .read:  "book"
        case .all:   "tray"
        }
    }

    /// Подпись сегмента зависит от вкладки
    func label(for status: WatchStatus) -> String {
        switch (self, status) {
        case (.all,   _):               return "Все"
        case (.watch, .planned):        return "Смотреть"
        case (.read,  .planned):        return "Читать"
        case (.watch, .completed):      return "Смотрел"
        case (.read,  .completed):      return "Читал"
        default: return ""
        }
    }
}


// ───────────── 3. Модель MediaItem  ─────────────
@Model
final class MediaItem {
    @Attribute(.unique) var id = UUID()

    // базовые поля
    var title:    String
    var genre:    String
    var activity: Activity
    var format:   String            // «фильм», «аниме», «книга» …

    // специфичные
    var author:      String?
    var releaseYear: Int?

    // статус + служебные
    var status:      WatchStatus
    var createdAt    = Date()
    var finishedAt  : Date?
    var priorityIdx  : Int = 0      // ручной порядок в очереди

    init(title: String,
         genre: String,
         activity: Activity,
         format: String,
         status: WatchStatus = .planned,
         author: String? = nil,
         releaseYear: Int? = nil) {
        self.title       = title
        self.genre       = genre
        self.activity    = activity
        self.format      = format
        self.status      = status
        self.author      = author
        self.releaseYear = releaseYear
    }
}
