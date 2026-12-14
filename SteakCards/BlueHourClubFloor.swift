import SwiftUI

struct BHSectionTitle: View {
    let title: String
    let label: String
    var body: some View {
        VStack(alignment:.leading,spacing:4) {
            HStack(spacing:7) {
                Rectangle().fill(BHInk.ice).frame(width:14,height:2)
                BHKicker(title:label,tint:BHInk.ice)
            }
            Text(title).font(BHType.display(48)).tracking(-1.3).foregroundStyle(BHInk.white)
        }.padding(.top,21).padding(.bottom,16)
    }
}

struct BHClubFloor: View {
    @EnvironmentObject private var store: CinderHouseStore
    let open: (BHHouseRoute) -> Void
    var body: some View {
        ScrollView {
            VStack(alignment:.leading,spacing:0) {
                BHSectionTitle(title:"The clubhouse",label:"Restaurant management")
                membership()
                Text("House operations").font(BHType.display(29)).padding(.top,23).padding(.bottom,4)
                crewEntry()
                BHRule()
                finishEntry()
                BHRule()
                ledgerEntry()
                Text("Service record").font(BHType.display(29)).padding(.top,20).padding(.bottom,12)
                recordGrid()
            }.padding(.horizontal,20).padding(.bottom,24)
        }.foregroundStyle(BHInk.white).scrollIndicators(.hidden)
    }

    private func membership() -> some View {
        ZStack(alignment:.leading) {
            BHDecorPrint(index:store.book.selectedFinish().number)
            LinearGradient(colors:[BHInk.black.opacity(0.82),.clear],startPoint:.leading,endPoint:.trailing)
            VStack(alignment:.leading,spacing:0) {
                HStack { BHKicker(title:"Blue Hour membership",tint:BHInk.ice); Spacer(); Image(systemName:"seal").foregroundStyle(BHInk.ice) }
                Text(store.book.rankName()).font(BHType.display(44)).padding(.top,12)
                Text("RANK \(String(format:"%02d",store.book.rank))  /  \(store.book.reputation) REP").font(BHType.mono(11)).tracking(0.65)
                BHProgressLine(fraction:store.book.progressToRank()).padding(.top,17)
                Text(store.book.rank == 30 ? "Highest house rank" : "\(store.book.remainingRep()) reputation to the next rank").font(BHType.body(14)).foregroundStyle(BHInk.ice).padding(.top,7)
            }.padding(17)
        }.clipShape(BHBevel(cut:9))
    }

    private func crewEntry() -> some View {
        Button { open(.team) } label: { BHEntry(icon:"person.2",title:"Kitchen brigade",subtitle:store.book.selectedChef().name+" · Level \(store.book.chefLevel)") }.buttonStyle(BHPress())
    }
    private func finishEntry() -> some View {
        Button { open(.interior) } label: { BHEntry(icon:"swatchpalette",title:"House interiors",subtitle:store.book.selectedFinish().name) }.buttonStyle(BHPress())
    }
    private func ledgerEntry() -> some View {
        Button { open(.ledger) } label: { BHEntry(icon:"text.book.closed",title:"Points ledger",subtitle:"Service, trial and season earnings") }.buttonStyle(BHPress())
    }
    private func recordGrid() -> some View {
        LazyVGrid(columns:[GridItem(.flexible()),GridItem(.flexible())],spacing:9) {
            statistic("Shifts",store.book.shiftCount,"flame")
            statistic("Perfect plates",store.book.perfect,"scope")
            statistic("Trial wins",store.book.trialWins,"suit.diamond")
            statistic("Tickets served",store.book.served,"fork.knife")
        }
    }
    private func statistic(_ label: String, _ amount: Int, _ symbol: String) -> some View {
        VStack(alignment:.leading,spacing:6) {
            HStack { Image(systemName:symbol).font(.system(size:14)); Spacer(); Text("\(amount)").font(BHType.display(27)) }.foregroundStyle(BHInk.ice)
            Text(label).font(BHType.strong(14)).foregroundStyle(BHInk.white)
        }.padding(12).background(BHInk.panel).overlay(Rectangle().strokeBorder(BHInk.line))
    }
}

struct BHProgressLine: View {
    let fraction: Double
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment:.leading) {
                Rectangle().fill(Color.white.opacity(0.18))
                Rectangle().fill(BHInk.ice).frame(width:geo.size.width*min(max(0,fraction),1))
            }
        }.frame(height:3).accessibilityHidden(true)
    }
}

struct BHCrewPanel: View {
    @EnvironmentObject private var store: CinderHouseStore
    var body: some View {
        VStack(spacing:0) {
            BHModalHeader(kicker:"Club management",title:"Kitchen brigade").padding(.horizontal,20).padding(.vertical,12)
            BHRule().padding(.horizontal,20)
            ScrollView {
                VStack(alignment:.leading,spacing:12) {
                    Text("Choose a lead chef for their house perk. Each training level widens the target window on the grill.")
                        .font(BHType.body(16)).foregroundStyle(BHInk.muted).padding(.vertical,4)
                    ForEach(BHClubChef.roster) { chef in crewCard(chef) }
                }.padding(20)
            }
        }.background(BHInk.base.ignoresSafeArea()).foregroundStyle(BHInk.white)
    }

    private func crewCard(_ chef: BHClubChef) -> some View {
        let active = store.book.activeChef == chef.id
        return VStack(alignment:.leading,spacing:11) {
            HStack {
                Image(systemName:chef.symbol).font(.system(size:21)).foregroundStyle(BHInk.ice)
                Spacer()
                BHKicker(title:active ? "On the pass" : chef.unlocked(in:store.book) ? "On roster" : "\(chef.wins) trial wins",tint:active ? BHInk.ice : BHInk.muted)
            }
            VStack(alignment:.leading,spacing:1) {
                Text(chef.name).font(BHType.display(30))
                Text(chef.specialty+" · Level \(store.book.level(of:chef))").font(BHType.mono(11)).foregroundStyle(BHInk.ice)
            }
            Text(chef.benefit).font(BHType.body(16))
            if chef.unlocked(in:store.book) { chefActions(chef,active:active) }
        }.frame(maxWidth:.infinity,alignment:.leading).padding(16).background(BHInk.panel)
            .overlay(Rectangle().strokeBorder(active ? BHInk.ice.opacity(0.7) : BHInk.line))
    }

    @ViewBuilder private func chefActions(_ chef: BHClubChef, active: Bool) -> some View {
        let cost = chef.trainingCost(in:store.book)
        HStack(spacing:10) {
            if !active {
                Button("Assign chef") { store.chooseChef(chef) }.buttonStyle(BHSmallControl())
            }
            if store.book.level(of:chef) >= 6 {
                Text("Training complete").font(BHType.strong(14)).foregroundStyle(BHInk.ice)
            } else if store.book.points >= cost {
                Button("Train · \(cost) pts") { store.train(chef) }.buttonStyle(BHSmallControl())
            } else {
                Text("Training · \(cost) pts  (\(cost-store.book.points) more needed)").font(BHType.body(14)).foregroundStyle(BHInk.muted)
            }
        }
    }
}

struct BHSmallControl: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.font(BHType.strong(15)).foregroundStyle(BHInk.black)
            .padding(.horizontal,13).frame(minHeight:40).background(BHInk.ice.opacity(configuration.isPressed ? 0.7 : 1))
            .clipShape(BHBevel(cut:4))
    }
}

struct BHFinishPanel: View {
    @EnvironmentObject private var store: CinderHouseStore
    var body: some View {
        VStack(spacing:0) {
            BHModalHeader(kicker:"Club management",title:"House interiors").padding(.horizontal,20).padding(.vertical,12)
            BHRule().padding(.horizontal,20)
            ScrollView {
                VStack(alignment:.leading,spacing:12) {
                    Text("Dress your clubhouse in a house finish. Win trials and complete seasons to collect more patterns.")
                        .font(BHType.body(16)).foregroundStyle(BHInk.muted)
                    ForEach(BHHouseFinish.catalog) { finish in swatch(finish) }
                }.padding(20)
            }
        }.background(BHInk.base.ignoresSafeArea()).foregroundStyle(BHInk.white)
    }

    @ViewBuilder private func swatch(_ finish: BHHouseFinish) -> some View {
        let owned = finish.unlocked(in:store.book)
        let active = finish.id == store.book.activeDecor
        let box = HStack(spacing:12) {
            BHDecorPrint(index:finish.number).frame(width:65,height:62).clipped()
            VStack(alignment:.leading,spacing:5) {
                Text(finish.name).font(BHType.strong(17))
                Text(active ? "Installed" : owned ? "Tap to install" : finish.requirement()).font(BHType.body(14)).foregroundStyle(active ? BHInk.ice : BHInk.muted)
            }
            Spacer()
            Image(systemName:active ? "checkmark" : owned ? "plus" : "lock").foregroundStyle(BHInk.ice).font(.system(size:13))
        }.padding(10).background(BHInk.panel).overlay(Rectangle().strokeBorder(active ? BHInk.ice : BHInk.line))
        if owned && !active { Button { store.decorate(finish) } label: { box }.buttonStyle(BHPress()) }
        else { box }
    }
}
