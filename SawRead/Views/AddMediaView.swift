//
//  AddMediaView.swift
//  SawRead
//


import SwiftUI
import SwiftData

struct AddMediaView: View {
    @Environment(\.dismiss) private var dismiss
    @FocusState private var focusTitle: Bool
    @Environment(\.modelContext) private var modelContext

    @State private var activity: Activity = .watch
    @State private var format  : String   = ""
    @State private var title   : String   = ""
    @State private var genre   : String   = ""
    @State private var author  : String   = ""
    @State private var yearStr : String   = ""

    let defaultStatus: WatchStatus

    var body: some View {
        NavigationStack {
            Form {
                Picker("Действие", selection: $activity) {
                    ForEach(Activity.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)

                TextField("Формат (фильм, книга…)", text: $format)
                TextField("Название", text: $title)
                TextField("Жанр", text: $genre)

                if activity == .read {
                    TextField("Автор", text: $author)
                } else {
                    TextField("Год выхода", text: $yearStr)
                        .keyboardType(.numberPad)
                }
            }
            .navigationTitle("Новая запись")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Сохранить", action: save)
                        .disabled(title.isEmpty || genre.isEmpty || format.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) { Button("Отмена") { dismiss() } }
            }
            .onAppear { focusTitle = true }
        }
        .glassScreenBackground()
    }

    // сохранение
    private func save() {
        let newItem = MediaItem(
            title: title,
            genre: genre,
            activity: activity,
            format: format,
            status: defaultStatus,
            author: activity == .read ? author : nil,
            releaseYear: activity == .watch ? Int(yearStr) : nil
        )
        
        // Упрощенная версия без predicate
        let allItems = (try? modelContext.fetch(FetchDescriptor<MediaItem>())) ?? []
        let plannedItems = allItems.filter { $0.status == WatchStatus.planned }
        let maxIdx = plannedItems.map(\.priorityIdx).max() ?? -1
        newItem.priorityIdx = maxIdx + 1
        
        modelContext.insert(newItem)
        dismiss()
    }
}
