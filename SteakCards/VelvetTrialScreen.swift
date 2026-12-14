import SwiftUI

struct VelvetTrialScreen: View {
    @EnvironmentObject private var store: CinderHouseStore
    @Environment(\.dismiss) private var dismiss
    @State private var activeID: String?
    @State private var match: VelvetMatch?
    @State private var slip: VelvetDealSlip?
    @State private var selectedID: String?
    @State private var choosingTable = false
    @State private var explaining = false
    @State private var leaving = false
    @State private var feedback = ""
    @State private var banked = 0

    private var tables: [VelvetTable] { VelvetTableBook.unlocked(wins: store.book.trialWins) }
    private var table: VelvetTable { tables.first { $0.id == activeID } ?? (store.book.trialWins == 0 ? tables.first : tables.last) ?? VelvetTableBook.tables[0] }
    private var deck: [VelvetCard] { VelvetCodex.deck(store.book.deckIDs, wins: store.book.trialWins) }

    var body: some View {
        VStack(spacing: 0) {
            VelvetModalBar(label: "Blue Hour / Card Room", close: close).padding(.horizontal, 20).padding(.top, 12)
            if let match {
                if match.finished { receipt(match) } else { playing(match) }
            } else {
                lobby()
            }
        }
        .background(BHInk.base.ignoresSafeArea())
        .foregroundStyle(BHInk.white)
        .preferredColorScheme(.dark)
        .interactiveDismissDisabled(match.map { !$0.finished } == true)
        .onAppear(perform: resume)
        .sheet(isPresented: $choosingTable) { tablePicker() }
        .sheet(isPresented: $explaining) { instructions() }
        .alert("Leave this table?", isPresented: $leaving) {
            Button("Save and leave") { dismiss() }
            Button("Retire hand", role: .destructive) { clearSavedTable(); dismiss() }
            Button("Keep playing", role: .cancel) {}
        } message: { Text("Save to return to this exact hand. Retiring ends the table without a payout.") }
    }

    private func close() {
        if let match, !match.finished { leaving = true }
        else { clearSavedTable(); dismiss() }
    }

    private func clearSavedTable() {
        if let slip { store.closeTrial(slip.id) }
        slip = nil
    }

    private func resume() {
        guard match == nil, let saved = store.book.activeTrial else { return }
        guard let game = saved.replay() else {
            store.closeTrial(saved.id)
            return
        }
        activeID = game.table.id
        selectedID = game.hand.first?.id
        slip = saved
        match = game
        if game.finished {
            banked = saved.bankedPoints ?? store.recordTrial(saved, game: game) ?? 0
        } else {
            feedback = "Your saved hand is ready."
        }
    }

    private func lobby() -> some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 19) {
                    HStack(alignment: .lastTextBaseline) {
                        Text("Card trials").font(BHType.display(41))
                        Spacer()
                        Button { explaining = true } label: {
                            Image(systemName: "questionmark.circle").font(.system(size: 21)).frame(width: 44, height: 44)
                        }.foregroundStyle(BHInk.ice).accessibilityLabel("How to play")
                    }
                    tablePoster()
                    HStack {
                        VelvetCaption(title: "At the table")
                        Spacer()
                        Button { choosingTable = true } label: {
                            HStack(spacing: 5) { Text("Change table"); Image(systemName: "chevron.down") }
                                .font(BHType.body(13)).frame(minHeight: 36)
                        }.foregroundStyle(BHInk.ice)
                    }
                    tableDetails(table)
                    HStack(spacing: 12) {
                        metric("Courses", "\(table.requests.count)")
                        metric("Target", "\(table.target)")
                        metric("Win purse", "+\(table.purse)")
                    }
                }
                .padding(.horizontal, 20).padding(.vertical, 16)
                .frame(maxWidth: 620)
                .frame(maxWidth: .infinity)
            }
            stickyButton("Deal the cards", "suit.diamond.fill", start)
        }
    }

    private func tablePoster() -> some View {
        ZStack {
            LinearGradient(colors: [Color(red:0.11,green:0.17,blue:0.34), BHInk.panel], startPoint: .topLeading, endPoint: .bottomTrailing)
            Canvas { ctx, size in
                for index in 0..<18 {
                    let inset = CGFloat(index) * 7
                    let ellipse = CGRect(x: -size.width*0.16-inset, y: -size.height*0.70-inset, width: size.width*1.35+2*inset, height: size.height*1.65+2*inset)
                    ctx.stroke(Path(ellipseIn: ellipse), with: .color(BHInk.ice.opacity(0.13)), lineWidth: 0.6)
                }
            }
            VStack(spacing: 0) {
                VelvetBannerCards(cards: posterCards(for: table))
                Text(table.name).font(BHType.display(29)).minimumScaleFactor(0.75).lineLimit(1).padding(.horizontal, 12).padding(.bottom, 14)
            }
        }
        .clipShape(VelvetPaper(corner: 12))
        .accessibilityLabel(table.name)
    }

    private func posterCards(for table: VelvetTable) -> [VelvetCard] {
        let schools = Array(table.requests.prefix(3))
        var cards: [VelvetCard] = []
        for suit in schools {
            if let card = deck.first(where: { $0.school == suit && !cards.contains($0) }) ??
                VelvetCodex.cards.first(where: { $0.school == suit && !cards.contains($0) }) {
                cards.append(card)
            }
        }
        return cards
    }

    private func tableDetails(_ item: VelvetTable) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(item.guest).font(BHType.body(16)).fixedSize(horizontal: false, vertical: true)
            HStack(alignment: .top, spacing: 9) {
                Image(systemName: "diamond.inset.filled").font(.system(size: 13)).foregroundStyle(BHInk.ice).padding(.top, 3)
                Text(item.rule.text).font(BHType.body(14)).foregroundStyle(BHInk.muted)
            }
        }
    }

    private func metric(_ label: String, _ amount: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Rectangle().fill(BHInk.line).frame(height: 1)
            Text(amount).font(BHType.display(26)).foregroundStyle(BHInk.ice)
            Text(label.uppercased()).font(BHType.mono(9)).tracking(0.9).foregroundStyle(BHInk.muted)
        }.frame(maxWidth: .infinity, alignment: .leading)
    }

    private func stickyButton(_ text: String, _ symbol: String, _ action: @escaping () -> Void) -> some View {
        BHAction(title: text, symbol: symbol, action: action)
            .padding(.horizontal, 20).padding(.vertical, 12)
            .frame(maxWidth: 620)
    }

    private func tablePicker() -> some View {
        VStack(spacing: 0) {
            VelvetModalBar(label: "Select a table") { choosingTable = false }.padding(20)
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(tables) { item in
                        Button {
                            activeID = item.id
                            choosingTable = false
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(item.name).font(BHType.display(23))
                                    Text("\(item.requests.count) courses  ·  \(item.target) target  ·  \(item.purse) points").font(BHType.body(13)).foregroundStyle(BHInk.muted)
                                }
                                Spacer()
                                Image(systemName: item.id == table.id ? "checkmark" : "arrow.up.right").foregroundStyle(BHInk.ice)
                            }.padding(.vertical, 13).contentShape(Rectangle())
                        }.buttonStyle(.plain)
                        Rectangle().fill(BHInk.line).frame(height: 1)
                    }
                    if let next = VelvetTableBook.nextTable(after: store.book.trialWins) {
                        Text("\(next.name) opens after \(next.wins) trial \(next.wins == 1 ? "win" : "wins").")
                            .font(BHType.body(14)).foregroundStyle(BHInk.muted).padding(.vertical, 14)
                    }
                }.padding(.horizontal, 20)
            }
        }.frame(maxWidth: .infinity).background(BHInk.base).foregroundStyle(BHInk.white).presentationDetents([.medium, .large])
    }

    private func instructions() -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VelvetModalBar(label: "Field guide") { explaining = false }
                Text("How to play").font(BHType.display(33))
                guideLine("The order", "Play one card on each course. The guest requests a suit each time. Reach the table’s target before the meal ends.")
                guideLine("The score", "Each card adds its printed base. Matching the guest earns 3 more. Card abilities and the house rule can add extra points.")
                guideLine("The hand", "You hold up to four cards from your eight-card deck. Tap a card to preview the score, then serve it. You draw another card while your pile lasts.")
                guideLine("The redraw", "Once per table, exchange a selected card with the top of your draw pile. Your returned card goes to the bottom.")
                guideLine("The purse", "Win to earn the purse plus a point for each point above target. A completed loss earns a small service tip.")
            }.padding(20)
        }.background(BHInk.base).foregroundStyle(BHInk.white).presentationDetents([.large])
    }

    private func guideLine(_ name: String, _ message: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(name).font(BHType.display(21)).foregroundStyle(BHInk.ice)
            Text(message).font(BHType.body(15)).fixedSize(horizontal: false, vertical: true)
        }
    }

    private func start() {
        if store.book.activeTrial != nil { resume(); return }
        let deal = deck.shuffled()
        let game = VelvetMatch(table: table, orderedDeck: deal)
        let saved = VelvetDealSlip(table: table, deck: deal)
        store.openTrial(saved)
        slip = saved
        selectedID = game.hand.first?.id
        feedback = ""
        banked = 0
        match = game
    }

    private func playing(_ game: VelvetMatch) -> some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    scoreboard(game)
                    requestStrip(game)
                    handHeader(game)
                    handStrip(game)
                    if let card = game.hand.first(where: { $0.id == selectedID }) {
                        forecast(card, game)
                    }
                    if !feedback.isEmpty {
                        Text(feedback).font(BHType.body(13)).foregroundStyle(BHInk.ice)
                            .accessibilityIdentifier("trial.feedback")
                    }
                    Text(game.table.rule.text).font(BHType.body(13)).foregroundStyle(BHInk.muted)
                }.padding(.horizontal, 20).padding(.vertical, 16).frame(maxWidth: 620).frame(maxWidth: .infinity)
            }
            if let id = selectedID, let card = game.hand.first(where: { $0.id == id }) {
                stickyButton("Serve card  +\(game.value(of: card).total)", "arrow.up.right", { serve(id) })
            }
        }
    }

    private func scoreboard(_ game: VelvetMatch) -> some View {
        HStack(alignment: .bottom, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                VelvetCaption(title: "Course \(game.course) / \(game.table.requests.count)")
                Text(game.table.name).font(BHType.display(30)).fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 4)
            VStack(alignment: .trailing, spacing: 2) {
                Text("\(game.score) / \(game.table.target)").font(BHType.mono(17)).foregroundStyle(BHInk.ice)
                VelvetCaption(title: "Score")
            }
        }
    }

    private func requestStrip(_ game: VelvetMatch) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            Text("Guest requests \(game.request?.title ?? "a course")").font(BHType.display(23))
            HStack(spacing: 6) {
                ForEach(Array(game.table.requests.enumerated()), id: \.offset) { index, suit in
                    VStack(spacing: 5) {
                        Image(systemName: suit.symbol).font(.system(size: 15))
                        Text(suit.title).font(BHType.mono(9)).lineLimit(1).minimumScaleFactor(0.7)
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 7)
                    .foregroundStyle(index == game.history.count ? suit.ink : (index < game.history.count ? BHInk.muted : suit.tint))
                    .background(index == game.history.count ? suit.tint : BHInk.base.opacity(0.65))
                }
            }
        }.padding(12).background(BHInk.panel)
    }

    private func handHeader(_ game: VelvetMatch) -> some View {
        HStack {
            VelvetCaption(title: "Your hand")
            Spacer()
            if game.canRedraw, let selectedID {
                Button { redraw(selectedID) } label: {
                    Label("Redraw once", systemImage: "arrow.triangle.2.circlepath")
                        .font(BHType.body(13)).frame(minHeight: 34)
                }.foregroundStyle(BHInk.ice).accessibilityIdentifier("trial.redraw")
            } else {
                Text(game.hasRedraw ? "Draw pile empty" : "Redraw used").font(BHType.body(12)).foregroundStyle(BHInk.muted)
            }
        }
    }

    private func handStrip(_ game: VelvetMatch) -> some View {
        ScrollView(.horizontal) {
            HStack(spacing: 9) {
                ForEach(game.hand) { card in
                    let isSelected = selectedID == card.id
                    Button { selectedID = card.id } label: {
                        VStack(spacing: 6) {
                            VelvetCardPrint(card: card, marker: isSelected ? "checkmark.diamond.fill" : nil, selected: isSelected)
                                .frame(width: 110, height: 143)
                            Rectangle().fill(isSelected ? BHInk.ice : Color.clear).frame(height: 2)
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("\(card.name), \(card.school.title), \(game.value(of: card).total) points this course")
                    .accessibilityAddTraits(isSelected ? [.isSelected] : [])
                }
            }.padding(.vertical, 2)
        }.scrollIndicators(.visible)
    }

    private func forecast(_ card: VelvetCard, _ game: VelvetMatch) -> some View {
        let value = game.value(of: card)
        return VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(card.name).font(BHType.display(23))
                Spacer()
                Text("+\(value.total) PTS").font(BHType.mono(14)).foregroundStyle(BHInk.ice)
            }
            Text(card.rule).font(BHType.body(14))
            Text("\(value.base) base  ·  \(value.pairing) match  ·  \(value.technique) ability  ·  \(value.house) house")
                .font(BHType.body(12)).foregroundStyle(BHInk.muted)
        }.frame(maxWidth: .infinity, alignment: .leading)
    }

    private func redraw(_ id: String) {
        guard var game = match, var saved = slip, let index = game.hand.firstIndex(where: { $0.id == id }), game.redraw(id) else { return }
        saved.recordRedraw(id)
        _ = store.recordTrial(saved, game: game)
        slip = saved
        selectedID = game.hand[index].id
        feedback = "Drew \(game.hand[index].name)."
        match = game
    }

    private func serve(_ id: String) {
        guard var game = match, var saved = slip, game.serve(id), let played = game.history.last else { return }
        saved.recordPlay(id)
        banked = store.recordTrial(saved, game: game) ?? 0
        slip = saved
        feedback = "\(played.card.name) earned \(played.value.total) points."
        selectedID = game.hand.first?.id
        match = game
    }

    private func receipt(_ game: VelvetMatch) -> some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VelvetCaption(title: game.table.name)
                    Text(game.won ? "Table won." : "Table closed.").font(BHType.display(41))
                    HStack {
                        metric("Final score", "\(game.score)")
                        metric("Target", "\(game.table.target)")
                        metric("Points earned", "+\(banked)")
                    }
                    if game.won {
                        let unlocks = VelvetCodex.cards.filter { $0.wins == store.book.trialWins }
                        if !unlocks.isEmpty {
                            Label("\(unlocks.count) new cards are ready in your collection.", systemImage: "sparkles")
                                .font(BHType.body(15)).foregroundStyle(BHInk.ice)
                        }
                    } else {
                        Text("Match the guest’s suit and combine your abilities with the house rule to reach the target.").font(BHType.body(15)).foregroundStyle(BHInk.muted)
                    }
                    VelvetCaption(title: "Service record")
                    ForEach(game.history) { play in recordLine(play) }
                    Button {
                        clearSavedTable()
                        match = nil
                        activeID = game.table.id
                    } label: {
                        Label("Visit another table", systemImage: "arrow.triangle.2.circlepath")
                            .font(BHType.body(15)).frame(maxWidth: .infinity, minHeight: 44)
                    }.foregroundStyle(BHInk.ice)
                }.padding(20).frame(maxWidth: 620).frame(maxWidth: .infinity)
            }
            stickyButton("Return to the club", "arrow.right", close)
        }
    }

    private func recordLine(_ play: VelvetPlay) -> some View {
        HStack(spacing: 12) {
            Text(String(format: "%02d", play.id)).font(BHType.mono(12)).foregroundStyle(BHInk.muted)
            Image(systemName: play.school.symbol).foregroundStyle(play.school.tint)
            Text(play.card.name).font(BHType.body(16))
            Spacer()
            Text("+\(play.value.total)").font(BHType.mono(14)).foregroundStyle(BHInk.ice)
        }
    }
}
