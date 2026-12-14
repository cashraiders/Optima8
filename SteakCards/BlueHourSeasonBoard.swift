import SwiftUI

struct BHSeasonBoard: View {
    @EnvironmentObject private var store: CinderHouseStore
    let open: (BHHouseRoute) -> Void
    private var chapter: BHClubSeason { store.book.activeChapter() }
    var body: some View {
        ScrollView {
            VStack(alignment:.leading,spacing:0) {
                BHSectionTitle(title:"Season journal",label:"The house circuit")
                chapterCover()
                if store.book.chapterDidFinish() { closingTicket() }
                HStack(alignment:.lastTextBaseline) {
                    Text("Season objectives").font(BHType.display(28))
                    Spacer()
                    BHKicker(title:"\(store.book.settledCourses(chapter)) / \(chapter.courses.count)")
                }.padding(.top,21).padding(.bottom,6)
                ForEach(chapter.courses) { item in objective(item); BHRule() }
                Button { open(.chapters) } label: { BHEntry(icon:"book.pages",title:"Browse all seasons",subtitle:"\(BHClubSeason.chapters.count) stops on the house circuit") }.buttonStyle(BHPress()).padding(.top,8)
            }.padding(.horizontal,20).padding(.bottom,25)
        }.foregroundStyle(BHInk.white).scrollIndicators(.hidden)
    }

    private func chapterCover() -> some View {
        VStack(alignment:.leading,spacing:0) {
            ZStack(alignment:.leading) {
                BHDecorPrint(index:store.book.seasonIndex+4)
                LinearGradient(colors:[BHInk.black.opacity(0.65),BHInk.black.opacity(0.05)],startPoint:.leading,endPoint:.trailing)
                VStack(alignment:.leading,spacing:6) {
                    BHKicker(title:String(format:"Season %02d   /   %@",store.book.seasonIndex+1,chapter.venue),tint:BHInk.ice)
                    Text(chapter.title).font(BHType.display(48)).tracking(-0.8)
                    HStack(spacing:6) { Image(systemName:"swatchpalette"); Text(chapter.finish) }.font(BHType.strong(14)).foregroundStyle(BHInk.ice)
                }.padding(17)
            }.frame(minHeight:137)
            Text(chapter.note).font(BHType.body(16)).foregroundStyle(BHInk.white).lineSpacing(2).padding(14)
        }.frame(maxWidth:.infinity,alignment:.leading).background(BHInk.panel).clipShape(BHBevel(cut:7))
    }

    private func objective(_ item: BHClubCourse) -> some View {
        let complete = store.book.claimedCourses.contains(item.id)
        let progress = store.book.courseProgress(item)
        return HStack(spacing:11) {
            Image(systemName:complete ? "checkmark" : item.metric.symbol()).font(.system(size:16))
                .foregroundStyle(BHInk.ice).frame(width:36,height:39).background(BHInk.panel)
            VStack(alignment:.leading,spacing:3) {
                Text(item.title).font(BHType.strong(16))
                Text(item.metric.instruction(item.goal)).font(BHType.body(14)).foregroundStyle(BHInk.muted)
            }
            Spacer(minLength:2)
            if complete {
                BHKicker(title:"Claimed",tint:BHInk.ice)
            } else if progress >= item.goal {
                Button("Claim +\(item.reward)") { store.claim(item) }.buttonStyle(BHSmallControl())
            } else {
                VStack(alignment:.trailing,spacing:4) {
                    Text("\(progress)/\(item.goal)").font(BHType.mono(12))
                    Text("+\(item.reward) PTS").font(BHType.mono(9)).foregroundStyle(BHInk.muted)
                }
            }
        }.padding(.vertical,12)
    }

    private func closingTicket() -> some View {
        VStack(alignment:.leading,spacing:10) {
            Text("Season complete").font(BHType.display(27))
            Text("\(chapter.finish) is ready to install in House interiors.").font(BHType.body(15)).foregroundStyle(BHInk.muted)
            if store.book.seasonIndex+1 < BHClubSeason.chapters.count {
                BHAction(title:"Open next season",symbol:"arrow.right") { store.advanceSeason() }
            } else { BHAction(title:"See house interiors",symbol:"arrow.right") { open(.interior) } }
        }.padding(.top,16)
    }
}

struct BHEditionPanel: View {
    @EnvironmentObject private var store: CinderHouseStore
    @State private var expanded: String?
    var body: some View {
        VStack(spacing:0) {
            BHModalHeader(kicker:"Season journal",title:"House circuit").padding(.horizontal,20).padding(.vertical,12)
            BHRule().padding(.horizontal,20)
            ScrollView {
                VStack(alignment:.leading,spacing:12) {
                    ForEach(Array(BHClubSeason.chapters.enumerated()),id:\.element.id) { index, chapter in edition(chapter,number:index) }
                }.padding(20)
            }
        }.foregroundStyle(BHInk.white).background(BHInk.base.ignoresSafeArea())
    }

    private func edition(_ chapter: BHClubSeason, number: Int) -> some View {
        let active = number == store.book.seasonIndex
        let finished = store.book.finishedSeasons.contains(chapter.id)
        let open = expanded == chapter.id
        return VStack(alignment:.leading,spacing:0) {
            Button { expanded = open ? nil : chapter.id } label: {
                HStack(spacing:12) {
                    ZStack {
                        BHDecorPrint(index:number+4)
                        Text(String(format:"%02d",number+1)).font(BHType.display(27))
                    }.frame(width:49,height:53).clipped()
                    VStack(alignment:.leading,spacing:3) {
                        Text(chapter.title).font(BHType.strong(18))
                        Text(finished ? "Completed" : active ? "In residence" : chapter.venue).font(BHType.body(14)).foregroundStyle(active ? BHInk.ice : BHInk.muted)
                    }
                    Spacer()
                    Image(systemName:open ? "chevron.up" : "chevron.down").font(.system(size:12))
                }.contentShape(Rectangle()).padding(11)
            }.buttonStyle(BHPress())
            if open {
                BHRule()
                VStack(alignment:.leading,spacing:7) {
                    Text(chapter.note).font(BHType.body(16))
                    Text("Finish · "+chapter.finish).font(BHType.strong(14)).foregroundStyle(BHInk.ice)
                    if number > store.book.seasonIndex { Text("Opens after "+BHClubSeason.chapters[number-1].title+".").font(BHType.body(14)).foregroundStyle(BHInk.muted) }
                }.padding(12)
            }
        }.background(BHInk.panel).overlay(Rectangle().strokeBorder(active ? BHInk.accent : BHInk.line))
    }
}
