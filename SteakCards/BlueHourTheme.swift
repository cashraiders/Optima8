import SwiftUI

enum BHInk {
    static let base = Color(red: 0.051, green: 0.059, blue: 0.078)
    static let panel = Color(red: 0.091, green: 0.104, blue: 0.137)
    static let raised = Color(red: 0.127, green: 0.143, blue: 0.186)
    static let line = Color(red: 0.197, green: 0.218, blue: 0.273)
    static let ice = Color(red: 0.685, green: 0.838, blue: 1.0)
    static let muted = Color(red: 0.610, green: 0.647, blue: 0.724)
    static let accent = Color(red: 0.396, green: 0.55, blue: 1.0)
    static let white = Color(red: 0.949, green: 0.957, blue: 0.973)
    static let royal = Color(red: 0.142, green: 0.284, blue: 0.817)
    static let black = Color(red: 0.038, green: 0.045, blue: 0.064)
}

enum BHType {
    static func display(_ size: CGFloat) -> Font { .custom("BarlowCondensed-Bold", size: size, relativeTo: .title) }
    static func body(_ size: CGFloat) -> Font { .custom("Barlow-Regular", size: size, relativeTo: .body) }
    static func strong(_ size: CGFloat) -> Font { .custom("Barlow-SemiBold", size: size, relativeTo: .body) }
    static func mono(_ size: CGFloat) -> Font { .custom("IBMPlexMono-Medium", size: size, relativeTo: .caption) }
}

struct BHAction: View {
    let title: String
    let symbol: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title).font(BHType.strong(17))
                Spacer()
                Image(systemName: symbol).font(.system(size: 16, weight: .semibold))
            }
            .foregroundStyle(BHInk.black).padding(.horizontal, 17)
            .frame(maxWidth: .infinity, minHeight: 49)
            .background(LinearGradient(colors: [BHInk.ice, Color(red: 0.59, green: 0.73, blue: 1)], startPoint: .leading, endPoint: .trailing))
            .clipShape(BHBevel(cut: 7))
        }.buttonStyle(BHPress())
    }
}

struct BHBevel: Shape {
    var cut: CGFloat = 7
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: r.origin)
            p.addLine(to: CGPoint(x: r.maxX - cut, y: r.minY))
            p.addLine(to: CGPoint(x: r.maxX, y: r.minY + cut))
            p.addLine(to: CGPoint(x: r.maxX, y: r.maxY))
            p.addLine(to: CGPoint(x: r.minX + cut, y: r.maxY))
            p.addLine(to: CGPoint(x: r.minX, y: r.maxY - cut))
            p.closeSubpath()
        }
    }
}

struct BHPress: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.opacity(configuration.isPressed ? 0.78 : 1)
            .scaleEffect(configuration.isPressed ? 0.987 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

struct BHKicker: View {
    let title: String
    var tint = BHInk.muted
    var body: some View {
        Text(title.uppercased()).font(BHType.mono(10)).tracking(1.3).foregroundStyle(tint)
    }
}

struct BHRule: View {
    var body: some View { Rectangle().fill(BHInk.line).frame(height: 1).accessibilityHidden(true) }
}

struct BHBrandMark: View {
    var body: some View {
        Canvas { ctx, s in
            let k = min(s.width,s.height) / 40
            ctx.scaleBy(x: k, y: k)
            var tile = Path()
            tile.move(to: CGPoint(x: 0, y: 7))
            for point in [(7,0),(36,0),(40,4),(40,33),(33,40),(4,40),(0,36)] {
                tile.addLine(to: CGPoint(x: point.0, y: point.1))
            }
            tile.closeSubpath()
            ctx.fill(tile, with: .linearGradient(Gradient(colors: [BHInk.ice, BHInk.accent]), startPoint: .zero, endPoint: CGPoint(x:40,y:40)))
            var flame = Path()
            flame.move(to: CGPoint(x: 22,y: 5))
            flame.addQuadCurve(to: CGPoint(x: 11,y: 20), control: CGPoint(x: 20,y: 13))
            flame.addQuadCurve(to: CGPoint(x: 15,y: 33), control: CGPoint(x: 5,y: 29))
            flame.addQuadCurve(to: CGPoint(x: 19,y: 22), control: CGPoint(x: 12,y: 27))
            flame.addQuadCurve(to: CGPoint(x: 21,y: 34), control: CGPoint(x: 18,y: 31))
            flame.addQuadCurve(to: CGPoint(x: 29,y: 13), control: CGPoint(x: 36,y: 29))
            flame.addQuadCurve(to: CGPoint(x: 24,y: 21), control: CGPoint(x: 30,y: 17))
            flame.addQuadCurve(to: CGPoint(x: 22,y: 5), control: CGPoint(x: 26,y: 12))
            flame.closeSubpath()
            ctx.fill(flame, with: .color(BHInk.black))
        }.accessibilityHidden(true)
    }
}

struct BHLogo: View {
    var body: some View {
        HStack(spacing: 9) {
            BHBrandMark().frame(width: 34, height: 34)
            VStack(alignment: .leading, spacing: 0) {
                Text("BLUE HOUR").font(BHType.display(22)).tracking(0.55)
                Text("S T E A K   C L U B").font(BHType.mono(7.5)).foregroundStyle(BHInk.ice)
            }.fixedSize()
        }.foregroundStyle(BHInk.white).accessibilityElement(children: .ignore).accessibilityLabel("Blue Hour Steak Club")
    }
}

struct BHModalHeader: View {
    let kicker: String
    let title: String
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 4) {
                BHKicker(title: kicker, tint: BHInk.ice)
                Text(title).font(BHType.display(37))
            }
            Spacer()
            Button { dismiss() } label: {
                Image(systemName: "xmark").font(.system(size: 15, weight: .medium))
                    .frame(width: 44, height: 44).background(BHInk.raised)
            }.accessibilityLabel("Close").buttonStyle(BHPress())
        }.foregroundStyle(BHInk.white)
    }
}

struct BHEntry: View {
    let icon: String
    let title: String
    let subtitle: String
    var suffix: String = ""
    var body: some View {
        HStack(spacing: 13) {
            Image(systemName: icon).font(.system(size: 19)).foregroundStyle(BHInk.ice)
                .frame(width: 40, height: 42).background(BHInk.raised)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(BHType.strong(17)).foregroundStyle(BHInk.white)
                Text(subtitle).font(BHType.body(14)).foregroundStyle(BHInk.muted)
            }
            Spacer(minLength: 3)
            if !suffix.isEmpty { Text(suffix).font(BHType.mono(11)).foregroundStyle(BHInk.ice) }
            Image(systemName: "chevron.right").font(.system(size: 11,weight: .bold)).foregroundStyle(BHInk.muted)
        }.padding(.vertical, 12).contentShape(Rectangle())
    }
}

struct BHBalance: View {
    let points: Int
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "diamond.inset.filled").font(.system(size: 12,weight: .semibold))
            Text("\(points) PTS").font(BHType.mono(11))
        }.foregroundStyle(BHInk.ice).padding(.horizontal, 9).frame(minHeight: 28)
            .overlay(Rectangle().strokeBorder(BHInk.line)).accessibilityElement(children: .ignore).accessibilityLabel("\(points) house points")
    }
}
