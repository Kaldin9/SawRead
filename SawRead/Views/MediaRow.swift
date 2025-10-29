//
//  MediaRow.swift
//  SawRead
//


import SwiftUI
import SwiftData

struct MediaRow: View {
    @Bindable var item: MediaItem
    @State private var editDate = false
    @State private var tempDate = Date()

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // иконка действия
            Image(systemName: item.activity.icon)
                .font(.title3)
                .frame(width: 28, height: 28)
                .glassCard(cornerRadius: 8)

            VStack(alignment: .leading, spacing: 2) {
                Text(item.title).font(.headline)
                Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            statusIcon
        }
        .padding(12)
        .glassCard()
        .contextMenu { contextMenu }
        .sheet(isPresented: $editDate) { dateSheet }
    }

    // динамический подзаголовок
    private var subtitle: String {
        var parts: [String] = [item.format]
        if let author = item.author { parts.append(author) }
        if let year = item.releaseYear { parts.append(String(year)) }
        parts.append(item.genre)
        if let date = item.finishedAt, item.status == .completed {
            parts.append(DateFormatter.localizedString(from: date, dateStyle: .short, timeStyle: .none))
        }
        return parts.joined(separator: " • ")
    }

    // иконка статуса
    @ViewBuilder private var statusIcon: some View {
        switch item.status {
        case .planned:
            Image(systemName: "circle")
        case .inProgress:
            Image(systemName: "clock")
        case .completed:
            Image(systemName: "checkmark.circle.fill")
        }
    }

    // чек-бокс
    private var completedBinding: Binding<Bool> {
        Binding(get: { item.status == .completed }) { newVal in
            if newVal {
                tempDate = Date()
                editDate = true
            } else {
                item.status = .inProgress
                item.finishedAt = nil
            }
        }
    }

    // контекстное меню
    @ViewBuilder private var contextMenu: some View {
        Button("В плане") { item.status = .planned }
        Button("В процессе") { item.status = .inProgress }
        Button("Завершено…") {
            tempDate = item.finishedAt ?? Date()
            editDate = true
        }
    }

    // выбор даты завершения
    private var dateSheet: some View {
        NavigationStack {
            VStack {
                DatePicker("Дата завершения", selection: $tempDate, displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .tint(Color.purple)
                    .padding()
                Spacer()
            }
            .navigationTitle("Завершено?")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Сохранить") {
                        item.status = .completed
                        item.finishedAt = tempDate
                        editDate = false
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Без даты") {
                        item.status = .completed
                        item.finishedAt = nil
                        editDate = false
                    }
                }
            }
        }
    }
}
