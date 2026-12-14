import SwiftUI

struct BHSplashSheet: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var progress = false
    var body: some View {
        ZStack {
            LinearGradient(colors:[BHInk.black, BHInk.base,Color(red:0.065,green:0.09,blue:0.18)],startPoint:.topLeading,endPoint:.bottomTrailing).ignoresSafeArea()
            VStack(spacing:16) {
                BHBrandMark().frame(width:64,height:64)
                Text("BLUE HOUR").font(BHType.display(48)).tracking(1).foregroundStyle(BHInk.white)
                Text("S T E A K   C L U B").font(BHType.mono(10)).foregroundStyle(BHInk.ice)
                ZStack(alignment:.leading) {
                    Rectangle().fill(BHInk.line)
                    Rectangle().fill(BHInk.ice).frame(width:progress ? 140 : 12)
                }.frame(width:140,height:2).padding(.top,13)
            }.accessibilityElement(children:.ignore).accessibilityLabel("Blue Hour Steak Club. Loading.")
        }.onAppear { withAnimation(reduceMotion ? nil : .easeOut(duration:0.95)) { progress = true } }
    }
}

struct BHWelcomeJournal: View {
    let finish: () -> Void
    @State private var step = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let titles = ["Welcome to\nBlue Hour.", "Pull up\na chair.", "Build your\nsteak club."]
    private let copy = [
        "Run the night kitchen. Read each ticket, hit the sear window, and finish the plate with the ingredient your guest ordered.",
        "Between shifts, take eight cards to the table. Read the brief and combine abilities to win house points and unlock rare cuts.",
        "Train your chefs, collect recipes, and work through themed seasons to earn new finishes for your restaurant."
    ]
    private let labels = ["The kitchen","The card room","The clubhouse"]
    var body: some View {
        GeometryReader { geo in
            VStack(spacing:0) {
                HStack {
                    BHLogo()
                    Spacer()
                    if step < 2 {
                        Button("Skip tour") { finish() }.font(BHType.strong(15)).foregroundStyle(BHInk.ice)
                            .padding(.horizontal,6).frame(minHeight:44)
                    }
                }.padding(.horizontal,22).padding(.vertical,8)
                BHRule().padding(.horizontal,22)
                ScrollView {
                    VStack(alignment:.leading,spacing:0) {
                        pageArt().frame(height:min(geo.size.height*0.32,266)).clipShape(BHBevel(cut:10))
                        HStack {
                            BHKicker(title:labels[step],tint:BHInk.ice)
                            Spacer()
                            BHKicker(title:"0\(step+1) / 03")
                        }.padding(.top,23)
                        Text(titles[step]).font(BHType.display(62)).tracking(-1.3).lineSpacing(-8)
                            .fixedSize(horizontal:false,vertical:true).padding(.top,7)
                        Text(copy[step]).font(BHType.body(18)).foregroundStyle(BHInk.muted)
                            .lineSpacing(3).fixedSize(horizontal:false,vertical:true).padding(.top,12)
                    }.padding(.horizontal,22).padding(.top,20).frame(maxWidth:.infinity,alignment:.leading)
                }.scrollIndicators(.hidden)
                HStack(spacing:12) {
                    if step > 0 {
                        Button { navigate(step-1) } label: {
                            Image(systemName:"arrow.left").frame(width:49,height:49)
                                .background(BHInk.panel).overlay(Rectangle().strokeBorder(BHInk.line))
                        }.accessibilityLabel("Previous page")
                    }
                    BHAction(title:step == 2 ? "Enter the club" : "Continue",symbol:"arrow.right") {
                        if step == 2 { finish() } else { navigate(step+1) }
                    }
                }.padding(.horizontal,22).padding(.top,14).padding(.bottom,12)
            }
        }.background(BHInk.base.ignoresSafeArea()).foregroundStyle(BHInk.white)
    }

    private func navigate(_ next: Int) {
        withAnimation(reduceMotion ? nil : .easeOut(duration:0.18)) { step = next }
    }

    @ViewBuilder private func pageArt() -> some View {
        GeometryReader { geo in
            ZStack(alignment:.bottomLeading) {
                if step == 0 {
                    Image("bh-steak").resizable().scaledToFill().frame(width:geo.size.width,height:geo.size.height).clipped()
                } else if step == 1 { BHCardPrint(style:.duel) }
                else {
                    BHDecorPrint(index:5)
                    Image(systemName:"building.columns").font(.system(size:94,weight:.ultraLight))
                        .foregroundStyle(BHInk.ice).frame(maxWidth:.infinity,maxHeight:.infinity)
                }
                HStack(spacing:4) {
                    ForEach(0..<3) { n in
                        Rectangle().fill(n == step ? BHInk.ice : .white.opacity(0.35)).frame(width:n == step ? 30 : 11,height:3)
                    }
                }.padding(14).accessibilityHidden(true)
            }
        }
    }
}
