import SwiftUI
import StoreKit

private struct BHHousePaper<Content: View>: View {
    let kicker: String
    let title: String
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(spacing: 0) {
            BHModalHeader(kicker: kicker, title: title)
                .padding(.horizontal, 20).padding(.vertical, 16)
            BHRule().padding(.horizontal, 20)
            ScrollView {
                VStack(alignment: .leading, spacing: 22, content: content)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
            }.scrollIndicators(.hidden)
        }.foregroundStyle(BHInk.white).background(BHInk.base.ignoresSafeArea())
    }
}

private enum BHSettingsDestination: String, Identifiable {
    case guide, tour, privacy
    var id: String { rawValue }
}

struct BHSettingsPanel: View {
    @EnvironmentObject private var store: CinderHouseStore
    @Environment(\.requestReview) private var requestReview
    @State private var destination: BHSettingsDestination?

    var body: some View {
        BHHousePaper(kicker: "Club office", title: "Settings") {
            VStack(alignment: .leading, spacing: 0) {
                heading("On this iPhone")
                Toggle(isOn: Binding(get: { store.book.haptics }, set: changeFeedback)) {
                    HStack(spacing: 13) {
                        rowIcon("waveform")
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Haptic feedback").font(BHType.strong(17))
                            Text("Feel taps and kitchen cues.").font(BHType.body(14)).foregroundStyle(BHInk.muted)
                        }
                    }
                }.tint(BHInk.royal).padding(.vertical, 14)
                BHRule()
            }
            VStack(alignment: .leading, spacing: 0) {
                heading("House guide")
                settingsLink("book", "How to play", "Kitchen, cards and club rules.") { destination = .guide }
                BHRule()
                settingsLink("play.rectangle", "Replay introduction", "Walk through the welcome tour.") { destination = .tour }
                BHRule()
            }
            VStack(alignment: .leading, spacing: 0) {
                heading("About")
                settingsLink("hand.raised", "Privacy Policy", "Read the privacy policy online.") { destination = .privacy }
                BHRule()
                settingsLink("star", "Rate App", "Rate Blue Hour on the App Store.") { requestReview() }
                BHRule()
                Text(version()).font(BHType.mono(10)).foregroundStyle(BHInk.muted).padding(.top, 16)
            }
        }.accessibilityHidden(destination != nil)
        .fullScreenCover(item: $destination) { page in
            switch page {
            case .guide: BHRulesPanel()
            case .tour: BHWelcomeJournal { destination = nil }
            case .privacy: BlueHourPrivacyPanel()
            }
        }
    }

    private func settingsLink(_ icon: String, _ title: String, _ subtitle: String, action: @escaping () -> Void) -> some View {
        Button { store.feedback(); action() } label: { BHEntry(icon: icon, title: title, subtitle: subtitle) }
            .buttonStyle(BHPress()).accessibilityLabel(title).accessibilityHint(subtitle)
    }

    private func changeFeedback(_ enabled: Bool) {
        store.setHaptics(enabled)
        if enabled { store.feedback() }
    }

    private func rowIcon(_ symbol: String) -> some View {
        Image(systemName: symbol).font(.system(size: 19)).foregroundStyle(BHInk.ice)
            .frame(width: 40, height: 42).background(BHInk.raised)
    }

    private func heading(_ title: String) -> some View {
        BHKicker(title: title, tint: BHInk.ice).padding(.top, 2).padding(.bottom, 4)
    }

    private func version() -> String {
        let values = Bundle.main.infoDictionary
        let release = values?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = values?["CFBundleVersion"] as? String ?? "1"
        return "BLUE HOUR  /  V\(release) (\(build))"
    }
}

struct BHLedgerPanel: View {
    @EnvironmentObject private var store: CinderHouseStore
    var body: some View {
        BHHousePaper(kicker: "Club accounts", title: "Points ledger") {
            balanceCard()
            VStack(alignment: .leading, spacing: 0) {
                BHKicker(title: "Recent activity").padding(.bottom, 12)
                BHRule()
                if store.book.history.isEmpty {
                    emptyLedger()
                } else {
                    ForEach(store.book.history) { entry in
                        receipt(entry)
                        BHRule()
                    }
                }
            }
        }
    }

    private func balanceCard() -> some View {
        HStack(alignment: .bottom, spacing: 9) {
            VStack(alignment: .leading, spacing: 2) {
                BHKicker(title: "Available balance", tint: BHInk.ice)
                HStack(alignment: .lastTextBaseline, spacing: 7) {
                    Text(store.book.points.formatted(.number.locale(Locale(identifier: "en_US"))))
                        .font(BHType.display(62)).minimumScaleFactor(0.55).lineLimit(1)
                    Text("PTS").font(BHType.mono(12)).foregroundStyle(BHInk.ice)
                }
            }
            Spacer(minLength: 2)
            Image(systemName: "diamond.inset.filled").font(.system(size: 36, weight: .light))
                .foregroundStyle(BHInk.ice.opacity(0.75)).padding(.bottom, 9).accessibilityHidden(true)
        }.padding(18).background(LinearGradient(colors: [BHInk.panel, BHInk.royal.opacity(0.56)], startPoint: .bottomLeading, endPoint: .topTrailing))
            .clipShape(BHBevel(cut: 9)).overlay(BHBevel(cut: 9).stroke(BHInk.ice.opacity(0.28)))
            .accessibilityElement(children: .combine)
    }

    private func emptyLedger() -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("The ledger is open").font(BHType.display(27))
            Text("Finish your first shift or card trial to see your receipt here.")
                .font(BHType.body(16)).foregroundStyle(BHInk.muted)
        }.padding(.vertical, 20)
    }

    private func receipt(_ entry: BHHouseReceipt) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: entry.icon).font(.system(size: 15)).foregroundStyle(BHInk.ice)
                .frame(width: 32, height: 34).background(BHInk.raised)
            VStack(alignment: .leading, spacing: 3) {
                Text(entry.title).font(BHType.strong(17))
                Text(entry.note).font(BHType.body(14)).foregroundStyle(BHInk.muted)
                Text(entry.date.formatted(.dateTime.locale(Locale(identifier: "en_US")).month(.abbreviated).day().hour().minute()))
                    .font(BHType.mono(9)).foregroundStyle(BHInk.muted).padding(.top, 2)
            }
            Spacer(minLength: 2)
            Text((entry.delta > 0 ? "+" : "") + String(entry.delta)).font(BHType.mono(13))
                .foregroundStyle(entry.delta >= 0 ? BHInk.ice : BHInk.white)
        }.padding(.vertical, 13).accessibilityElement(children: .combine)
    }
}

struct BHDispatchPanel: View {
    @EnvironmentObject private var store: CinderHouseStore
    @EnvironmentObject private var wire: BlueWireBoard
    let returnToService: () -> Void

    var body: some View {
        BHHousePaper(kicker: "Front of house", title: "Daily dispatch") {
            dispatchTicket()
            deliveryStatus()
            BHAction(title: "Back to service board", symbol: "arrow.up.right", action: returnToService)
        }
    }

    private func dispatchTicket() -> some View {
        let claimed = store.book.hasClaimedDispatch(wire.dispatch.id)
        return VStack(alignment: .leading, spacing: 16) {
            HStack {
                BHKicker(title: "Special order", tint: BHInk.ice)
                Spacer()
                Image(systemName: "bell").foregroundStyle(BHInk.ice)
            }
            Text(wire.dispatch.title).font(BHType.display(42)).tracking(-0.9)
            Text(wire.dispatch.detail).font(BHType.body(18)).foregroundStyle(BHInk.white)
            BHRule()
            HStack(alignment: .lastTextBaseline) {
                VStack(alignment: .leading, spacing: 3) {
                    BHKicker(title: claimed ? "Bonus received" : "Shift bonus")
                    Text("+\(wire.dispatch.bonus) PTS").font(BHType.display(34)).foregroundStyle(BHInk.ice)
                }
                Spacer()
                if claimed { Image(systemName: "checkmark.seal.fill").foregroundStyle(BHInk.ice).accessibilityLabel("Claimed") }
            }
        }.padding(19).background(LinearGradient(colors: [BHInk.royal.opacity(0.52), BHInk.panel], startPoint: .topTrailing, endPoint: .bottomLeading))
            .clipShape(BHBevel(cut: 10)).overlay(BHBevel(cut: 10).stroke(BHInk.ice.opacity(0.32)))
    }

    private func deliveryStatus() -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(wire.online ? "Live from the pass" : "Offline edition", systemImage: wire.online ? "antenna.radiowaves.left.and.right" : "tray.and.arrow.down")
                .font(BHType.strong(17)).foregroundStyle(BHInk.ice)
            Text("Earn this bonus once by finishing a qualifying shift. A new order arrives at midnight UTC.")
                .font(BHType.body(15)).foregroundStyle(BHInk.muted)
            if !wire.online {
                Text("The house schedule keeps today’s order playable offline.")
                    .font(BHType.body(15)).foregroundStyle(BHInk.muted)
            }
        }.fixedSize(horizontal: false, vertical: true)
    }
}

private enum BHGuideSection: String, CaseIterable {
    case kitchen = "Kitchen", cards = "Card room", club = "Club"
}

struct BHRulesPanel: View {
    @State private var section = BHGuideSection.kitchen

    var body: some View {
        BHHousePaper(kicker: "House guide", title: "How to play") {
            sectionPicker()
            VStack(alignment: .leading, spacing: 0) {
                switch section {
                case .kitchen: kitchenPages()
                case .cards: cardPages()
                case .club: clubPages()
                }
            }
        }
    }

    private func sectionPicker() -> some View {
        HStack(spacing: 3) {
            ForEach(BHGuideSection.allCases, id: \.self) { item in
                Button { section = item } label: {
                    Text(item.rawValue).font(BHType.strong(15)).foregroundStyle(section == item ? BHInk.black : BHInk.muted)
                        .frame(maxWidth: .infinity, minHeight: 44).background(section == item ? BHInk.ice : BHInk.panel)
                }.buttonStyle(BHPress()).accessibilityAddTraits(section == item ? .isSelected : [])
            }
        }.clipShape(BHBevel(cut: 5))
    }

    @ViewBuilder private func kitchenPages() -> some View {
        guideEntry("list.bullet.rectangle", "Read the ticket", "Each shift has three orders. Check the requested cut, doneness and finishing ingredient before firing the grill.")
        guideEntry("flame", "Find the sear", "Pull the steak when the heat marker enters the highlighted band. Manual heat lets you advance the marker one step at a time.")
        guideEntry("fork.knife", "Finish the plate", "Match the ingredient on the ticket, then serve. Hitting the target band and choosing the right finish makes a perfect plate.")
        guideEntry("doc.text", "Close your shift", "Collect the shift receipt to bank your points. A daily dispatch can add a bonus once per day.")
    }

    @ViewBuilder private func cardPages() -> some View {
        guideEntry("rectangle.stack", "Bring eight cards", "Build an eight-card deck in My deck. At the table you draw four cards and play one for each course.")
        guideEntry("suit.diamond", "Match the guest", "Tap a card to preview its score. Matching the requested suit adds three points to its base. Its ability and the table rule can add more.")
        guideEntry("arrow.triangle.2.circlepath", "Use your redraw", "Once per table, exchange a selected card for the top card of your draw pile. The returned card goes to the bottom.")
        guideEntry("flag.checkered", "Beat the target", "Meet the table target by the final course to win its purse. Wins open new cards, tables and restaurant rewards.")
    }

    @ViewBuilder private func clubPages() -> some View {
        guideEntry("person.2", "Train the crew", "Choose an active chef for a house perk. Spend points on training to widen that chef’s searing window in future shifts.")
        guideEntry("book", "Fill the collection", "Service and trials build your rank. Higher ranks and trial wins open recipes, finishing ingredients and special orders.")
        guideEntry("building.2", "Dress the room", "Apply an unlocked finish in the club. Table victories and completed seasons add more finishes to choose from.")
        guideEntry("flag", "Work through a season", "Complete the active chapter’s courses and claim their rewards. Finish every course to unlock its room finish and the next chapter.")
    }

    private func guideEntry(_ symbol: String, _ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Label(title, systemImage: symbol).font(BHType.display(25)).foregroundStyle(BHInk.ice)
            Text(detail).font(BHType.body(16)).foregroundStyle(BHInk.white)
            BHRule().padding(.top, 7)
        }.padding(.bottom, 16).accessibilityElement(children: .combine)
    }
}
