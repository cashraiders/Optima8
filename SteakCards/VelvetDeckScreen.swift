import SwiftUI

struct VelvetDeckScreen: View {
    @EnvironmentObject private var store: CinderHouseStore
    @Environment(\.dismiss) private var dismiss
    @State private var browsingLibrary = false
    @State private var school: VelvetSchool?
    @State private var unlockedOnly = true
    @State private var inspected: VelvetCard?
    @State private var notice = ""
    @State private var openLists = false

    private var deck: [VelvetCard] { VelvetCodex.deck(store.book.deckIDs, wins: store.book.trialWins) }
    private var owned: [VelvetCard] { VelvetCodex.unlockedCards(wins: store.book.trialWins) }
    private var pool: [VelvetCard] {
        let collection = browsingLibrary ? (unlockedOnly ? owned : VelvetCodex.cards) : deck
        return collection.filter { school == nil || $0.school == school }
    }

    var body: some View {
        VStack(spacing: 0) {
            VelvetModalBar(label: "Blue Hour / Card Room") { dismiss() }
                .padding(.horizontal, 20).padding(.top, 12)
            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    binderTitle()
                    tabs()
                    if !notice.isEmpty {
                        Label(notice, systemImage: "checkmark").font(BHType.body(13)).foregroundStyle(BHInk.ice)
                    }
                    filters()
                    if pool.isEmpty {
                        Text("No cards of this suit in the current selection.")
                            .font(BHType.body(15)).foregroundStyle(BHInk.muted).padding(.vertical, 20)
                    } else {
                        collectionGrid()
                        if browsingLibrary, unlockedOnly, let next = VelvetCodex.nextUnlock(after: store.book.trialWins).first {
                            Text("The next cards open at \(next.wins) trial \(next.wins == 1 ? "win" : "wins").")
                                .font(BHType.body(14)).foregroundStyle(BHInk.muted)
                        }
                    }
                }.padding(.horizontal, 20).padding(.vertical, 16).frame(maxWidth: 620).frame(maxWidth: .infinity)
            }
        }
        .background(BHInk.base.ignoresSafeArea()).foregroundStyle(BHInk.white).preferredColorScheme(.dark)
        .sheet(isPresented: $openLists) {
            VelvetListShelf(current: deck.map(\.id), wins: store.book.trialWins) { ids, name in
                store.saveDeck(ids)
                notice = "\(name) is your playing deck."
            }
        }
        .sheet(item: $inspected) { card in
            VelvetCardDetail(card: card, deck: deck, owned: owned, wins: store.book.trialWins) { outgoing, incoming in
                swap(outgoing, for: incoming)
            }.presentationDetents([.large])
        }
    }

    private func binderTitle() -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .lastTextBaseline) {
                Text("Deck binder").font(BHType.display(40))
                Spacer()
                Text("\(owned.count)/\(VelvetCodex.cards.count)").font(BHType.mono(14)).foregroundStyle(BHInk.ice)
            }
            Text("Pick a card to inspect its ability or make a swap.")
                .font(BHType.body(15)).foregroundStyle(BHInk.muted)
        }
    }

    private func tabs() -> some View {
        HStack(spacing: 0) {
            tab("Playing deck", active: !browsingLibrary) { browsingLibrary = false }
            tab("Collection", active: browsingLibrary) { browsingLibrary = true }
        }
        .overlay { Rectangle().strokeBorder(BHInk.line, lineWidth: 1) }
    }

    private func tab(_ title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title).font(BHType.body(15)).frame(maxWidth: .infinity, minHeight: 43)
                .foregroundStyle(active ? BHInk.base : BHInk.muted)
                .background(active ? BHInk.ice : BHInk.panel)
        }.buttonStyle(.plain).accessibilityAddTraits(active ? [.isSelected] : [])
    }

    private func filters() -> some View {
        HStack {
            Menu {
                Button("All suits") { school = nil }
                ForEach(VelvetSchool.allCases) { suit in
                    Button { school = suit } label: { Label(suit.title, systemImage: suit.symbol) }
                }
            } label: {
                Label(school?.title ?? "All suits", systemImage: "line.3.horizontal.decrease")
                    .font(BHType.body(14)).frame(minHeight: 38)
            }
            Spacer()
            if browsingLibrary {
                Menu {
                    Button("Unlocked cards") { unlockedOnly = true }
                    Button("Include locked cards") { unlockedOnly = false }
                } label: {
                    HStack { Text(unlockedOnly ? "Unlocked" : "All cards"); Image(systemName: "chevron.down") }
                        .font(BHType.body(14)).frame(minHeight: 38)
                }
            } else {
                Button { openLists = true } label: {
                    Label("Deck lists", systemImage: "rectangle.stack").font(BHType.body(14)).frame(minHeight: 38)
                }
            }
        }.foregroundStyle(BHInk.ice)
    }

    private func collectionGrid() -> some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 131, maximum: 200), spacing: 14)], alignment: .leading, spacing: 18) {
            ForEach(pool) { card in
                let locked = card.wins > store.book.trialWins
                Button { inspected = card } label: {
                    VStack(alignment: .leading, spacing: 6) {
                        VelvetCardPrint(card: card, marker: mark(card)).aspectRatio(0.82, contentMode: .fit)
                            .opacity(locked ? 0.62 : 1)
                        Text(subtitle(card)).font(BHType.mono(9)).tracking(0.8)
                            .foregroundStyle(locked ? BHInk.muted : BHInk.ice).lineLimit(1)
                    }
                }.buttonStyle(.plain).accessibilityLabel("\(card.name). \(subtitle(card)). View card.")
            }
        }
    }

    private func mark(_ card: VelvetCard) -> String? {
        if card.wins > store.book.trialWins { return "lock.fill" }
        return deck.contains(card) ? "checkmark.diamond.fill" : nil
    }

    private func subtitle(_ card: VelvetCard) -> String {
        if card.wins > store.book.trialWins { return "LOCKED · \(card.wins) WINS" }
        if deck.contains(card) { return "IN PLAYING DECK" }
        return "AVAILABLE"
    }

    private func swap(_ outgoing: VelvetCard, for incoming: VelvetCard) {
        var ids = deck.map(\.id)
        guard let index = ids.firstIndex(of: outgoing.id), !ids.contains(incoming.id), owned.contains(incoming) else { return }
        ids[index] = incoming.id
        store.saveDeck(ids)
        notice = "\(incoming.name) replaced \(outgoing.name)."
    }
}

private struct VelvetCardDetail: View {
    @Environment(\.dismiss) private var dismiss
    let card: VelvetCard
    let deck: [VelvetCard]
    let owned: [VelvetCard]
    let wins: Int
    let commit: (VelvetCard, VelvetCard) -> Void
    @State private var swapping = false

    private var equipped: Bool { deck.contains(card) }
    private var isLocked: Bool { card.wins > wins }
    private var alternatives: [VelvetCard] { equipped ? owned.filter { !deck.contains($0) } : deck }

    var body: some View {
        VStack(spacing: 0) {
            VelvetModalBar(label: swapping ? "Deck exchange" : "Card detail") { dismiss() }
                .padding(.horizontal, 20).padding(.top, 12)
            if swapping {
                tradeList()
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 19) {
                        VelvetCardPrint(card: card).frame(width: 149, height: 190)
                            .rotationEffect(.degrees(-3)).padding(.vertical, 7)
                            .frame(maxWidth: .infinity)
                        VStack(alignment: .leading, spacing: 6) {
                            VelvetCaption(title: "\(card.school.title) suit")
                            Text(card.name).font(BHType.display(36))
                            Text(card.rule).font(BHType.body(16))
                        }
                        Rectangle().fill(BHInk.line).frame(height: 1)
                        specification("Base value", "\(card.power) points")
                        specification("Acquisition", card.unlockLabel)
                        specification("Status", isLocked ? "Locked" : (equipped ? "In playing deck" : "In collection"))
                        if isLocked {
                            let remaining = card.wins - wins
                            Text("Win \(remaining) more \(remaining == 1 ? "trial" : "trials") to use this card.")
                                .font(BHType.body(14)).foregroundStyle(BHInk.muted)
                        }
                    }.padding(20).frame(maxWidth: 620).frame(maxWidth: .infinity)
                }
                BHAction(title: isLocked ? "Back to binder" : (equipped ? "Choose a replacement" : "Add to playing deck"),
                         symbol: isLocked ? "arrow.left" : "arrow.left.arrow.right") {
                    if isLocked { dismiss() } else { swapping = true }
                }.padding(.horizontal, 20).padding(.vertical, 12).frame(maxWidth:620)
            }
        }.background(BHInk.base.ignoresSafeArea()).foregroundStyle(BHInk.white)
    }

    private func specification(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label).font(BHType.body(15)).foregroundStyle(BHInk.muted)
            Spacer()
            Text(value).font(BHType.body(15))
        }
    }

    private func tradeList() -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text(equipped ? "Swap out \(card.name)" : "Bring in \(card.name)")
                    .font(BHType.display(29))
                Text(equipped ? "Choose a card from your collection to take its place." : "Choose the card to replace in your playing deck.")
                    .font(BHType.body(14)).foregroundStyle(BHInk.muted)
                ForEach(alternatives) { option in
                    Button { exchange(option) } label: { tradeRow(option) }
                        .buttonStyle(.plain)
                }
                Button("Back to card") { swapping = false }
                    .font(BHType.body(15)).foregroundStyle(BHInk.ice)
                    .frame(maxWidth: .infinity, minHeight: 44)
            }.padding(20).frame(maxWidth:620).frame(maxWidth:.infinity)
        }
    }

    private func tradeRow(_ option: VelvetCard) -> some View {
        HStack(spacing: 11) {
            Image(systemName: option.school.symbol).foregroundStyle(option.school.tint)
                .frame(width: 32, height: 40).background(BHInk.panel)
            VStack(alignment: .leading, spacing: 4) {
                Text(option.name).font(BHType.display(21))
                Text("\(option.power) base. \(option.rule)").font(BHType.body(13))
                    .foregroundStyle(BHInk.muted).multilineTextAlignment(.leading)
            }
            Spacer()
            Image(systemName: "arrow.right").font(.system(size: 12)).foregroundStyle(BHInk.ice)
        }.padding(.vertical, 5).contentShape(Rectangle())
    }

    private func exchange(_ option: VelvetCard) {
        if equipped { commit(card, option) } else { commit(option, card) }
        dismiss()
    }
}
