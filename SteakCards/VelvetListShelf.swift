import SwiftUI

struct VelvetListShelf: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("bluehour.deck.archive.v1") private var archive = Data()
    @State private var naming = false
    @State private var draft = ""
    @State private var removing: VelvetSavedList?
    @State private var errorText: String?
    let current: [String]
    let wins: Int
    let choose: ([String], String) -> Void

    private var saved: [VelvetSavedList] { VelvetArchives.decode(archive) }
    private var presets: [VelvetLineup] { VelvetLineupBook.presets.filter { $0.available(after: wins) } }
    private var nextPreset: VelvetLineup? {
        VelvetLineupBook.presets.filter { !$0.available(after: wins) }.min { $0.threshold < $1.threshold }
    }

    var body: some View {
        VStack(spacing: 0) {
            VelvetModalBar(label: "Deck archive") { dismiss() }.padding(.horizontal, 20).padding(.top, 12)
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Deck lists").font(BHType.display(36))
                    Text("Keep your own lineups or equip a house selection.")
                        .font(BHType.body(15)).foregroundStyle(BHInk.muted)
                    Button { naming = true; draft = "" } label: {
                        Label("Save current deck", systemImage: "plus")
                            .font(BHType.strong(16)).frame(maxWidth: .infinity, minHeight: 44)
                            .overlay { Rectangle().strokeBorder(BHInk.line) }
                    }.buttonStyle(.plain).foregroundStyle(BHInk.ice)
                    if !saved.isEmpty {
                        VelvetCaption(title: "Your lists")
                        ForEach(saved) { list in savedRow(list) }
                    }
                    VelvetCaption(title: "House selections")
                    ForEach(presets) { preset in presetRow(preset) }
                    if let nextPreset {
                        Text("\(nextPreset.name) opens at \(nextPreset.threshold) trial \(nextPreset.threshold == 1 ? "win" : "wins").")
                            .font(BHType.body(14)).foregroundStyle(BHInk.muted)
                    }
                }.padding(20).frame(maxWidth: 620).frame(maxWidth: .infinity)
            }
        }
        .background(BHInk.base.ignoresSafeArea()).foregroundStyle(BHInk.white)
        .alert("Save deck list", isPresented: $naming) {
            TextField("Deck name", text: $draft)
            Button("Cancel", role: .cancel) {}
            Button("Save") { save() }.disabled(!VelvetArchives.canSave(name: draft, among: saved))
        } message: { Text("Give this eight-card lineup a unique name.") }
        .confirmationDialog("Delete this saved list?", isPresented: deleteBinding(), titleVisibility: .visible, presenting: removing) { list in
            Button("Delete \(list.name)", role: .destructive) { delete(list) }
            Button("Cancel", role: .cancel) {}
        }
        .alert("Unable to save deck lists", isPresented: errorBinding()) { Button("OK", role: .cancel) {} } message: { Text(errorText ?? "") }
    }

    private func savedRow(_ list: VelvetSavedList) -> some View {
        HStack(spacing: 8) {
            if list.available(after: wins) {
                Button { equip(list.ids, name: list.name) } label: {
                    deckRow(list.name, note: suitCounts(list.ids), current: isCurrent(list.ids))
                }.buttonStyle(.plain)
            } else {
                Label(list.name + " · cards locked", systemImage: "lock").font(BHType.body(15)).foregroundStyle(BHInk.muted)
                Spacer()
            }
            Button { removing = list } label: {
                Image(systemName: "trash").frame(width: 40, height: 44).foregroundStyle(BHInk.muted)
            }.buttonStyle(.plain).accessibilityLabel("Delete \(list.name)")
        }
    }

    private func presetRow(_ preset: VelvetLineup) -> some View {
        Button { equip(preset.ids, name: preset.name) } label: {
            deckRow(preset.name, note: preset.note, current: isCurrent(preset.ids))
        }.buttonStyle(.plain)
    }

    private func deckRow(_ title: String, note: String, current: Bool) -> some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                Text(title).font(BHType.display(21))
                Text(note).font(BHType.body(13)).multilineTextAlignment(.leading).foregroundStyle(BHInk.muted)
            }
            Spacer(minLength: 3)
            Image(systemName: current ? "checkmark.diamond.fill" : "arrow.up.right").font(.system(size: 13)).foregroundStyle(BHInk.ice)
        }.padding(12).background(BHInk.panel).contentShape(Rectangle())
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(title). \(note) \(current ? "Equipped" : "Equip deck").")
    }

    private func suitCounts(_ ids: [String]) -> String {
        let cards = ids.compactMap(VelvetCodex.card)
        return VelvetSchool.allCases.compactMap { school in
            let count = cards.filter { $0.school == school }.count
            return count > 0 ? "\(count) \(school.title)" : nil
        }.joined(separator: " · ")
    }

    private func isCurrent(_ ids: [String]) -> Bool {
        Set(ids) == Set(current)
    }

    private func equip(_ ids: [String], name: String) {
        choose(ids, name)
        dismiss()
    }

    private func save() {
        guard VelvetArchives.canSave(name: draft, among: saved) else { return }
        var lists = saved
        lists.append(VelvetSavedList(id: UUID(), name: VelvetArchives.normalName(draft), ids: current))
        write(lists)
    }

    private func delete(_ list: VelvetSavedList) {
        write(saved.filter { $0.id != list.id })
        removing = nil
    }

    private func write(_ lists: [VelvetSavedList]) {
        if let bytes = VelvetArchives.encode(lists) { archive = bytes }
        else { errorText = "Your previous lists are still available. Try saving again." }
    }

    private func deleteBinding() -> Binding<Bool> {
        Binding(get: { removing != nil }, set: { if !$0 { removing = nil } })
    }

    private func errorBinding() -> Binding<Bool> {
        Binding(get: { errorText != nil }, set: { if !$0 { errorText = nil } })
    }
}
