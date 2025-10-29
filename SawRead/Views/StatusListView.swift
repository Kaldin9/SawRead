//
//  StatusListView.swift
//  SawRead
//


import SwiftUI
import SwiftData

struct StatusListView: View {
    // «живой» запрос из БД по статусу (инициализируется через init)
    @Query private var items: [MediaItem]
    let status: WatchStatus
    @Environment(\.modelContext) private var modelContext

    // фильтр «Все / Смотрю / Читаю»
    @State private var filter: ActivityFilter = .all
    enum ActivityFilter: String, CaseIterable, Identifiable {
        case all = "Все", watch = "Смотрю", read = "Читаю"
        var id: Self { self }
    }

    init(status: WatchStatus) {
        self.status = status
        let predicate = #Predicate<MediaItem> { $0.status == status }
        _items = Query(filter: predicate)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                // сегмент сортировки
                Picker("Фильтр", selection: $filter) {
                    ForEach(ActivityFilter.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .glassCard(cornerRadius: 14)

                // список
                List {
                    ForEach(filteredItems) { item in
                        MediaRow(item: item)
                            .listRowSeparator(.hidden)
                            .listRowInsets(.init())
                            .padding(.vertical, 4)
                    }
                    .onDelete(perform: delete)
                    .onMove(perform: status == .planned ? moveRow : nil)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle(status.rawValue)
            .toolbar { toolbarContent }
        }
        .glassScreenBackground()
    }

    // фильтрация по сегменту
    private var filteredItems: [MediaItem] {
        items
            .filter { filter == .all ? true : ($0.activity == (filter == .watch ? .watch : .read)) }
            .sorted { $0.createdAt > $1.createdAt }
    }

    // тулбар – плюс только во «В планах»
    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        if status == .planned {
            ToolbarItem(placement: .navigationBarLeading) {
                EditButton()
            }
            ToolbarItem(placement: .primaryAction) {
                Button { showAdd = true } label: { Image(systemName: "plus") }
            }
        }
    }

    // добавление
    @State private var showAdd = false

    // удаление/перемещение
    private func delete(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(items[index])
        }
    }
    private func moveRow(from src: IndexSet, to dst: Int) {
        var arr = filteredItems
        arr.move(fromOffsets: src, toOffset: dst)
        for (idx, itm) in arr.enumerated() { itm.priorityIdx = idx }
    }
}
