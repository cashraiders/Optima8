import SwiftUI

struct CinderKitchenScreen: View {
    @EnvironmentObject private var store: CinderHouseStore
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
    @State private var shift: CinderKitchenShift?

    var body: some View {
        VStack(spacing: 0) {
            BHModalHeader(kicker: "Blue Hour / Service", title: shift?.stage == .report ? "Shift report" : "Grill station")
                .padding(.horizontal, 20).padding(.top, 22).padding(.bottom, 12)
            if let shift {
                ScrollView {
                    VStack(alignment: .leading, spacing: 19) {
                        if shift.stage == .report {
                            reportHeader(shift)
                            reportRows(shift)
                            if shift.perfect == shift.tickets.count { perfectStamp() }
                        } else {
                            progressStrip(shift)
                            ticketHero(shift)
                            ticketSpecs(shift)
                            stationPanel(shift)
                        }
                    }
                    .frame(maxWidth: 620, alignment: .leading)
                    .padding(.horizontal, 20).padding(.bottom, 20)
                    .frame(maxWidth: .infinity)
                }
                .scrollIndicators(.hidden)
                actionBar(shift)
            } else {
                Spacer()
                ProgressView().tint(BHInk.ice)
                Spacer()
            }
        }
        .background(BHInk.base.ignoresSafeArea())
        .foregroundStyle(BHInk.white)
        .preferredColorScheme(.dark)
        .onAppear(perform: openStation)
        .onDisappear { pauseStation() }
        .onChange(of: scenePhase) { _, value in
            if value == .active { resumeStation() } else { pauseStation() }
        }
        .onChange(of: voiceOver) { _, enabled in
            if enabled { change { $0.useManualHeat(at: Date()) } }
        }
        .onChange(of: reduceMotion) { _, enabled in
            if enabled { change { $0.useManualHeat(at: Date()) } }
        }
    }

    private func openStation() {
        let next = store.book.shiftCount + 1
        let current = CinderKitchenArchive.current(number: next, rank: store.book.rank, wins: store.book.trialWins, chefLevel: store.book.chefLevel)
        shift = current
        CinderKitchenArchive.save(current)
        resumeStation()
    }

    private func change(_ apply: (inout CinderKitchenShift) -> Void) {
        guard var current = shift, current.number == store.book.shiftCount + 1 else { return }
        apply(&current)
        shift = current
        CinderKitchenArchive.save(current)
    }

    private func pauseStation() {
        guard shift?.stage == .searing else { return }
        change { $0.pauseSear(at: Date()) }
    }

    private func resumeStation() {
        guard shift?.stage == .searing else { return }
        change {
            if reduceMotion || voiceOver { $0.useManualHeat(at: Date()) }
            $0.resumeSear(at: Date())
        }
    }

    private func reward(_ shift: CinderKitchenShift) -> Int {
        store.serviceReward(points: shift.points, served: shift.receipts.count, perfect: shift.perfect)
    }

    private func collect(_ completed: CinderKitchenShift) {
        guard completed.stage == .report, completed.number == store.book.shiftCount + 1 else { return }
        store.finishService(points: completed.points, served: completed.receipts.count, perfect: completed.perfect)
        CinderKitchenArchive.clear()
        shift = nil
        dismiss()
    }

    private func progressStrip(_ shift: CinderKitchenShift) -> some View {
        VStack(spacing: 9) {
            HStack {
                BHKicker(title: String(format: "Shift %02d", shift.number), tint: BHInk.ice)
                Spacer()
                BHKicker(title: "Order \(shift.ticketIndex + 1) of \(shift.tickets.count)")
            }
            HStack(spacing: 4) {
                ForEach(shift.tickets.indices, id: \.self) { index in
                    Rectangle()
                        .fill(index < shift.ticketIndex ? BHInk.accent : (index == shift.ticketIndex ? BHInk.ice : BHInk.line))
                        .frame(height: 3)
                }
            }.accessibilityHidden(true)
        }
    }

    private func ticketHero(_ shift: CinderKitchenShift) -> some View {
        let ticket = shift.ticket
        return VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 7) {
                Image(systemName: ticket.recipe.isSpecial ? "sparkles" : "fork.knife")
                    .font(.system(size: 11, weight: .semibold))
                Text(ticket.recipe.isSpecial ? "CHEF’S SPECIAL" : ticket.recipe.region.uppercased())
                    .font(BHType.mono(10)).tracking(1.2)
            }.foregroundStyle(BHInk.ice)
            Spacer(minLength: 18)
            Text(String(format: "TABLE %02d", ticket.table))
                .font(BHType.mono(10)).tracking(1.2).foregroundStyle(BHInk.ice)
            Text(ticket.recipe.name)
                .font(BHType.display(36))
                .lineLimit(2).minimumScaleFactor(0.84)
        }
        .padding(16).frame(maxWidth: .infinity, minHeight: 145, alignment: .leading)
        .background {
            GeometryReader { geo in
                ZStack {
                    Image("bh-steak").resizable().scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height).clipped()
                    LinearGradient(colors: [Color.black.opacity(0.90), Color.black.opacity(0.55), Color.black.opacity(0.10)], startPoint: .leading, endPoint: .trailing)
                }
            }
        }
        .clipShape(BHBevel(cut: 8))
        .overlay(BHBevel(cut: 8).stroke(BHInk.line, lineWidth: 1))
    }

    private func ticketSpecs(_ shift: CinderKitchenShift) -> some View {
        HStack(alignment: .top, spacing: 15) {
            specification("Doneness", shift.ticket.doneness.rawValue)
            Rectangle().fill(BHInk.line).frame(width: 1, height: 36)
            specification("Requested finish", shift.ticket.finish.name)
        }.padding(.bottom, 3)
    }

    private func specification(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            BHKicker(title: label)
            Text(value).font(BHType.strong(17))
        }.frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder private func stationPanel(_ shift: CinderKitchenShift) -> some View {
        switch shift.stage {
        case .ready, .searing:
            heatPanel(shift)
        case .finishing:
            finishPanel(shift)
        case .receipt:
            if let receipt = shift.receipts.last { receiptPanel(receipt, shift: shift) }
        case .report:
            EmptyView()
        }
    }

    private func heatPanel(_ shift: CinderKitchenShift) -> some View {
        VStack(alignment: .leading, spacing: 13) {
            stationTitle(number: "01", name: "Sear the cut", symbol: "flame")
            Text(shift.manualHeat ? "Raise the heat until the marker reaches the blue band, then pull the steak." : "Pull the steak when the moving marker reaches the blue band.")
                .font(BHType.body(16)).foregroundStyle(BHInk.muted).fixedSize(horizontal: false, vertical: true)
            if shift.stage == .searing && !shift.manualHeat {
                TimelineView(.animation(minimumInterval: 1 / 30)) { tick in
                    CinderKitchenGauge(value: shift.heat(at: tick.date), goal: shift.targetRange())
                }
            } else {
                CinderKitchenGauge(value: shift.heat(at: Date()), goal: shift.targetRange())
            }
            if shift.stage == .searing {
                if shift.manualHeat {
                    controlLink("Raise heat", symbol: "plus", action: { change { $0.stepHeat() } })
                } else {
                    controlLink("Use step controls", symbol: "slider.horizontal.3", action: {
                        change { $0.useManualHeat(at: Date()) }
                    })
                }
            }
        }
        .padding(16).background(BHInk.panel)
        .overlay(Rectangle().strokeBorder(BHInk.line, lineWidth: 1))
    }

    private func stationTitle(number: String, name: String, symbol: String) -> some View {
        HStack(spacing: 10) {
            Text(number).font(BHType.mono(11)).foregroundStyle(BHInk.ice)
                .frame(width: 29, height: 25).overlay(Rectangle().strokeBorder(BHInk.line, lineWidth: 1))
            Text(name).font(BHType.display(24))
            Spacer()
            Image(systemName: symbol).font(.system(size: 17)).foregroundStyle(BHInk.ice)
        }
    }

    private func controlLink(_ title: String, symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 7) {
                Image(systemName: symbol).font(.system(size: 12, weight: .bold))
                Text(title).font(BHType.strong(15))
            }.foregroundStyle(BHInk.ice).padding(.horizontal, 12).frame(minHeight: 42)
                .background(BHInk.raised)
        }.buttonStyle(BHPress())
    }

    private func finishPanel(_ shift: CinderKitchenShift) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            stationTitle(number: "02", name: "Choose the finish", symbol: "leaf")
            ForEach(shift.ticket.choices, id: \.self) { id in
                if let ingredient = CinderKitchenLibrary.ingredient(id) {
                    ingredientButton(ingredient, selected: shift.selectedID == id)
                }
            }
        }.padding(16).background(BHInk.panel)
            .overlay(Rectangle().strokeBorder(BHInk.line, lineWidth: 1))
    }

    private func ingredientButton(_ ingredient: CinderKitchenIngredient, selected: Bool) -> some View {
        Button {
            change { $0.chooseFinish(ingredient.id) }
        } label: {
            HStack(spacing: 10) {
                Image(systemName: selected ? "checkmark.square.fill" : "square")
                    .font(.system(size: 17)).foregroundStyle(selected ? BHInk.ice : BHInk.muted)
                Text(ingredient.name).font(BHType.strong(16)).foregroundStyle(BHInk.white)
                Spacer(minLength: 4)
                Text(ingredient.family.uppercased()).font(BHType.mono(9)).foregroundStyle(BHInk.muted)
            }
            .padding(.horizontal, 11).frame(minHeight: 43)
            .background(selected ? BHInk.accent.opacity(0.14) : BHInk.base)
            .overlay(Rectangle().strokeBorder(selected ? BHInk.accent : BHInk.line))
            .contentShape(Rectangle())
        }.buttonStyle(BHPress()).accessibilityLabel(ingredient.name).accessibilityValue(ingredient.family)
            .accessibilityIdentifier("kitchen.ingredient." + ingredient.id).accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func receiptPanel(_ receipt: CinderKitchenReceipt, shift: CinderKitchenShift) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                BHKicker(title: "From the pass", tint: BHInk.ice)
                Spacer()
                BHBalance(points: receipt.points)
            }
            Text(receipt.verdict).font(BHType.display(33))
            BHRule()
            resultRow("Sear", value: receipt.searFeedback(for: shift.ticket), success: receipt.searScore == 2)
            resultRow("Finish", value: receipt.matched ? "As requested" : "House variation", success: receipt.matched)
            if shift.ticket.recipe.isSpecial {
                resultRow("Special order", value: "+6 included", success: true)
            }
        }.padding(16).background(BHInk.panel)
            .overlay(Rectangle().strokeBorder(BHInk.line, lineWidth: 1))
    }

    private func resultRow(_ label: String, value: String, success: Bool) -> some View {
        HStack(spacing: 6) {
            Text(label).font(BHType.body(15)).foregroundStyle(BHInk.muted)
            Spacer()
            Text(value).font(BHType.strong(15))
            Image(systemName: success ? "checkmark.circle.fill" : "circle.dotted")
                .font(.system(size: 13)).foregroundStyle(success ? BHInk.ice : BHInk.muted)
        }
    }

    private func reportHeader(_ shift: CinderKitchenShift) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            BHKicker(title: String(format: "Service %02d / closed", shift.number), tint: BHInk.ice)
            Text("Service complete.").font(BHType.display(36))
            HStack(alignment: .firstTextBaseline, spacing: 9) {
                Text("+\(reward(shift))").font(BHType.display(66))
                Text("HOUSE POINTS").font(BHType.mono(11)).tracking(1).foregroundStyle(BHInk.ice)
            }
            BHRule()
            Text("\(shift.receipts.count) orders served  ·  \(shift.perfect) perfect")
                .font(BHType.body(16)).foregroundStyle(BHInk.white)
        }
        .padding(20).frame(maxWidth: .infinity, alignment: .leading)
        .background(LinearGradient(colors: [BHInk.royal.opacity(0.65), BHInk.panel], startPoint: .topLeading, endPoint: .bottomTrailing))
        .clipShape(BHBevel(cut: 9))
    }

    private func reportRows(_ shift: CinderKitchenShift) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            BHKicker(title: "Service ledger").padding(.bottom, 6)
            ForEach(shift.receipts.indices, id: \.self) { index in
                let receipt = shift.receipts[index]
                HStack(spacing: 11) {
                    Text("0\(index + 1)").font(BHType.mono(12)).foregroundStyle(BHInk.ice)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(shift.tickets[index].recipe.name).font(BHType.strong(17))
                        Text(receipt.perfect ? "Perfect plate" : "Served").font(BHType.body(14)).foregroundStyle(BHInk.muted)
                    }
                    Spacer()
                    Text("+\(receipt.points)").font(BHType.mono(14)).foregroundStyle(BHInk.ice)
                }.padding(.vertical, 9)
                BHRule()
            }
            if reward(shift) > shift.points {
                HStack {
                    Text("Service bonuses").font(BHType.strong(16))
                    Spacer()
                    Text("+\(reward(shift) - shift.points)").font(BHType.mono(14)).foregroundStyle(BHInk.ice)
                }.padding(.vertical, 9)
            }
        }
    }

    private func perfectStamp() -> some View {
        Label("Three perfect plates", systemImage: "seal.fill")
            .font(BHType.strong(16)).foregroundStyle(BHInk.ice)
    }

    private func actionBar(_ shift: CinderKitchenShift) -> some View {
        VStack(spacing: 0) {
            BHRule()
            Group {
                switch shift.stage {
                case .ready:
                    BHAction(title: "Start sear", symbol: "flame.fill") {
                        change { $0.startSear(at: Date(), manual: reduceMotion || voiceOver) }
                    }
                case .searing:
                    BHAction(title: "Pull from grill", symbol: "arrow.up") {
                        change { $0.pullSear(at: Date()) }
                    }
                case .finishing:
                    BHAction(title: "Serve plate", symbol: "fork.knife") {
                        change { $0.servePlate() }
                    }
                    .disabled(shift.selectedID == nil)
                    .opacity(shift.selectedID == nil ? 0.48 : 1)
                case .receipt:
                    BHAction(title: shift.receipts.count == shift.tickets.count ? "View shift report" : "Next order", symbol: "arrow.right") {
                        change { $0.advanceTicket() }
                    }
                case .report:
                    BHAction(title: "Collect \(reward(shift)) points", symbol: "diamond.inset.filled") { collect(shift) }
                }
            }.padding(.horizontal, 20).padding(.vertical, 12).frame(maxWidth: 640)
        }.background(BHInk.base)
    }
}

private struct CinderKitchenGauge: View {
    let value: Double
    let goal: ClosedRange<Double>

    var body: some View {
        VStack(spacing: 7) {
            GeometryReader { geo in
                let width = geo.size.width
                ZStack(alignment: .leading) {
                    Rectangle().fill(BHInk.base).frame(height: 30)
                    HStack(spacing: 0) {
                        ForEach(0..<21, id: \.self) { i in
                            Rectangle().fill(BHInk.line).frame(width: 1, height: i.isMultiple(of: 5) ? 18 : 8)
                            if i < 20 { Spacer(minLength: 0) }
                        }
                    }.frame(height: 30)
                    Rectangle().fill(BHInk.accent.opacity(0.57))
                        .frame(width: width * CGFloat(goal.upperBound - goal.lowerBound), height: 30)
                        .overlay(Rectangle().strokeBorder(BHInk.ice, lineWidth: 1))
                        .offset(x: width * CGFloat(goal.lowerBound))
                    Rectangle().fill(BHInk.white).frame(width: 3, height: 39)
                        .shadow(color: .black, radius: 2)
                        .offset(x: (width - 3) * CGFloat(value))
                }.frame(height: 40)
            }.frame(height: 40)
            HStack {
                Text("LOW")
                Spacer()
                Text("HEAT")
                Spacer()
                Text("HIGH")
            }.font(BHType.mono(9)).tracking(0.8).foregroundStyle(BHInk.muted)
        }.accessibilityElement(children: .ignore)
            .accessibilityLabel("Grill heat")
            .accessibilityValue("\(Int(value * 100)) percent. Target \(Int(goal.lowerBound * 100)) to \(Int(goal.upperBound * 100)) percent.")
    }
}
