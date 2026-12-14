import SwiftUI

enum BHHouseTab: String, CaseIterable {
    case service = "Service"
    case pantry = "Collection"
    case club = "Club"
    case season = "Seasons"

    func symbol(selected: Bool) -> String {
        switch self {
        case .service: return selected ? "flame.fill" : "flame"
        case .pantry: return selected ? "square.grid.2x2.fill" : "square.grid.2x2"
        case .club: return selected ? "building.2.fill" : "building.2"
        case .season: return selected ? "flag.fill" : "flag"
        }
    }
}

enum BHHouseRoute: String, Identifiable {
    case kitchen, trial, deck, settings, ledger, dispatch, team, interior, chapters
    var id: String { rawValue }
}

struct BHClubDoor: View {
    @StateObject private var store = CinderHouseStore()
    @StateObject private var wire = BlueWireBoard()
    @Environment(\.scenePhase) private var phase
    @State private var tab = BHHouseTab.service
    @State private var route: BHHouseRoute?
    var body: some View {
        Group {
            if !store.book.completedOnboarding { BHWelcomeJournal { store.welcome() } }
            else { mainStage }
        }.environmentObject(store).environmentObject(wire)
            .foregroundStyle(BHInk.white).tint(BHInk.ice)
            .task {
                if phase == .active { wire.start() }
            }
            .onReceive(wire.$dispatch) { store.dispatch = $0 }
            .onChange(of:phase) { _, p in
                if p == .active { wire.start() }
                else if p == .background { wire.stop() }
            }
    }

    private var mainStage: some View {
        VStack(spacing:0) {
            masthead()
            BHRule().padding(.horizontal,20)
            Group {
                switch tab {
                case .service: BHServiceBoard(open:present)
                case .pantry: BHCollectionBoard()
                case .club: BHClubFloor(open:present)
                case .season: BHSeasonBoard(open:present)
                }
            }.frame(maxWidth:.infinity,maxHeight:.infinity)
            tabRail()
        }
        .background(BHInk.base.ignoresSafeArea())
        .accessibilityHidden(route != nil)
        .fullScreenCover(item:$route) { destination in
            modal(destination).environmentObject(store).environmentObject(wire)
                .environment(\.locale,Locale(identifier:"en_US")).preferredColorScheme(.dark).tint(BHInk.ice)
        }
    }

    private func present(_ next: BHHouseRoute) { store.feedback(); route = next }

    @ViewBuilder private func modal(_ destination: BHHouseRoute) -> some View {
        switch destination {
        case .kitchen: CinderKitchenScreen()
        case .trial: VelvetTrialScreen()
        case .deck: VelvetDeckScreen()
        case .settings: BHSettingsPanel()
        case .ledger: BHLedgerPanel()
        case .dispatch: BHDispatchPanel { route = nil; tab = .service }
        case .team: BHCrewPanel()
        case .interior: BHFinishPanel()
        case .chapters: BHEditionPanel()
        }
    }

    private func masthead() -> some View {
        HStack(spacing:12) {
            BHLogo()
            Spacer()
            Button { present(.ledger) } label: { BHBalance(points:store.book.points).frame(minHeight:44) }
                .buttonStyle(BHPress()).accessibilityHint("Open the points ledger")
            Button { present(.settings) } label: {
                Image(systemName:"slider.horizontal.3").font(.system(size:18, weight:.medium))
                    .foregroundStyle(BHInk.white).frame(width:44,height:44)
            }.buttonStyle(BHPress()).accessibilityLabel("Settings")
        }.padding(.leading,20).padding(.trailing,10).padding(.vertical,7)
    }

    private func tabRail() -> some View {
        HStack(spacing:0) {
            ForEach(BHHouseTab.allCases,id:\.self) { item in
                Button {
                    if tab != item { store.feedback(); tab = item }
                } label: {
                    VStack(spacing:5) {
                        Rectangle().fill(tab == item ? BHInk.ice : .clear).frame(width:26,height:2).padding(.bottom,5)
                        Image(systemName:item.symbol(selected:tab == item)).font(.system(size:18,weight:.medium))
                        Text(item.rawValue).font(BHType.strong(12))
                    }.frame(maxWidth:.infinity).padding(.bottom,6)
                        .foregroundStyle(tab == item ? BHInk.ice : BHInk.muted).contentShape(Rectangle())
                }.buttonStyle(BHPress()).accessibilityAddTraits(tab == item ? .isSelected : [])
            }
        }.padding(.horizontal,9).background(BHInk.base).overlay(alignment:.top) { BHRule().offset(y:-1) }
    }
}

struct BHServiceBoard: View {
    @EnvironmentObject private var store: CinderHouseStore
    @EnvironmentObject private var wire: BlueWireBoard
    let open: (BHHouseRoute) -> Void
    var body: some View {
        ScrollView {
            VStack(alignment:.leading,spacing:0) {
                pageHeading()
                shiftPoster()
                cardRoom()
                dispatchTeaser()
                if store.book.shiftCount > 0 || store.book.trials > 0 { lastReceipt() }
            }.padding(.horizontal,20).padding(.bottom,26)
        }.scrollIndicators(.hidden)
    }

    private func pageHeading() -> some View {
        VStack(alignment:.leading,spacing:4) {
            HStack {
                HStack(spacing:7) {
                    Rectangle().fill(BHInk.ice).frame(width:14,height:2)
                    BHKicker(title:"Front of house",tint:BHInk.ice)
                }
                Spacer()
                Text(Date().formatted(.dateTime.locale(Locale(identifier:"en_US")).month(.abbreviated).day()).uppercased())
                    .font(BHType.mono(10)).foregroundStyle(BHInk.muted)
            }
            Text("Service board").font(BHType.display(48)).tracking(-1.3)
        }.padding(.top,21).padding(.bottom,16)
    }

    private func shiftPoster() -> some View {
        let resume = CinderKitchenArchive.hasOpenShift(shiftCount:store.book.shiftCount)
        return Button { open(.kitchen) } label: {
            ZStack(alignment:.leading) {
                GeometryReader { geo in
                    Image("bh-steak").resizable().scaledToFill().frame(width:geo.size.width,height:geo.size.height).clipped()
                }
                LinearGradient(stops:[.init(color:.black.opacity(0.65),location:0),.init(color:.black.opacity(0.22),location:0.43),.init(color:.clear,location:0.76)],startPoint:.leading,endPoint:.trailing)
                VStack(alignment:.leading,spacing:0) {
                    HStack(spacing:6) {
                        Image(systemName:"flame.fill").font(.system(size:10))
                        Text(String(format:"KITCHEN  /  SHIFT %02d",store.book.shiftCount+1)).font(BHType.mono(10)).tracking(0.7)
                    }.foregroundStyle(BHInk.ice)
                    Spacer(minLength:12)
                    Text("Night\nservice").font(BHType.display(54)).lineSpacing(-8).tracking(-1.1)
                        .foregroundStyle(.white).fixedSize(horizontal:false,vertical:true)
                    Spacer(minLength:12)
                    HStack(spacing:13) {
                        Text(resume ? "Resume shift" : "Start shift").font(BHType.strong(16))
                        Image(systemName:"arrow.up.right").font(.system(size:13,weight:.bold))
                    }.padding(.horizontal,15).frame(minHeight:38).background(BHInk.ice)
                        .foregroundStyle(BHInk.black).clipShape(BHBevel(cut:5))
                }.padding(17)
                VStack { Spacer(); HStack { Spacer(); Text("03 TICKETS").font(BHType.mono(9)).tracking(0.7)
                    .padding(.horizontal,6).padding(.vertical,4).background(.black.opacity(0.64)).padding(12) } }.foregroundStyle(.white)
            }.frame(minHeight:219).clipShape(BHBevel(cut:9))
                .overlay(BHBevel(cut:9).stroke(BHInk.ice.opacity(0.24),lineWidth:1))
        }.buttonStyle(BHPress()).accessibilityLabel(resume ? "Resume shift" : "Start shift").accessibilityHint("Cook three orders in the kitchen")
    }

    private func cardRoom() -> some View {
        VStack(alignment:.leading,spacing:11) {
            HStack(alignment:.lastTextBaseline) {
                Text("The card room").font(BHType.display(30)).tracking(-0.4)
                Spacer()
                BHKicker(title:"\(store.book.trialWins) wins")
            }
            HStack(alignment:.top,spacing:12) {
                featureTile("Card trials","Play a hand",style:.duel,route:.trial)
                featureTile("My deck","Build your lineup",style:.deck,route:.deck)
            }
        }.padding(.top,21)
    }

    private func featureTile(_ title: String, _ detail: String, style: BHPrintStyle, route: BHHouseRoute) -> some View {
        Button { open(route) } label: {
            VStack(alignment:.leading,spacing:0) {
                BHCardPrint(style:style).frame(height:83).clipped()
                HStack(alignment:.top,spacing:2) {
                    VStack(alignment:.leading,spacing:2) {
                        Text(title).font(BHType.display(24)).foregroundStyle(BHInk.white)
                        Text(detail).font(BHType.body(13)).foregroundStyle(BHInk.muted)
                    }
                    Spacer(minLength:0)
                    Image(systemName:"arrow.up.right").font(.system(size:11,weight:.semibold)).foregroundStyle(BHInk.ice).padding(.top,6)
                }.padding(.horizontal,12).padding(.top,8).padding(.bottom,12)
            }.frame(maxWidth:.infinity,alignment:.leading).background(BHInk.panel)
                .overlay(Rectangle().strokeBorder(BHInk.line)).clipShape(BHBevel(cut:5))
        }.buttonStyle(BHPress()).accessibilityLabel(title)
    }

    private func dispatchTeaser() -> some View {
        let done = store.book.hasClaimedDispatch(wire.dispatch.id)
        return Button { open(.dispatch) } label: {
            HStack(spacing:12) {
                Image(systemName:"antenna.radiowaves.left.and.right").font(.system(size:20)).foregroundStyle(BHInk.ice)
                VStack(alignment:.leading,spacing:3) {
                    BHKicker(title:"Daily dispatch",tint:BHInk.ice)
                    Text(wire.dispatch.title).font(BHType.strong(17)).foregroundStyle(BHInk.white)
                }
                Spacer()
                Text(done ? "CLAIMED" : "+\(wire.dispatch.bonus) PTS").font(BHType.mono(10)).foregroundStyle(BHInk.ice)
                Image(systemName:"chevron.right").font(.system(size:10,weight:.semibold)).foregroundStyle(BHInk.muted)
            }.padding(14).background(BHInk.panel).overlay(Rectangle().strokeBorder(BHInk.line))
        }.buttonStyle(BHPress()).padding(.top,18)
    }

    @ViewBuilder private func lastReceipt() -> some View {
        if let latest = store.book.history.first {
            Button { open(.ledger) } label: {
                BHEntry(icon:"list.bullet.rectangle",title:latest.title,subtitle:latest.note,suffix:"Ledger")
            }.buttonStyle(BHPress()).padding(.top,8)
        }
    }
}
