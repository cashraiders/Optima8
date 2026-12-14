import SwiftUI

extension VelvetSchool {
    var tint: Color {
        switch self {
        case .ember: return Color(red: 0.72, green: 0.82, blue: 1.0)
        case .brine: return Color(red: 0.54, green: 0.90, blue: 0.97)
        case .grove: return Color(red: 0.65, green: 0.89, blue: 0.83)
        case .steel: return Color(red: 0.80, green: 0.79, blue: 1.0)
        }
    }

    var ink: Color {
        switch self {
        case .ember: return Color(red: 0.14, green: 0.20, blue: 0.43)
        case .brine: return Color(red: 0.03, green: 0.26, blue: 0.35)
        case .grove: return Color(red: 0.09, green: 0.25, blue: 0.25)
        case .steel: return Color(red: 0.19, green: 0.15, blue: 0.35)
        }
    }
}

struct VelvetPaper: Shape {
    var corner: CGFloat = 7

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: corner, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - corner))
        path.addLine(to: CGPoint(x: rect.maxX - corner, y: rect.maxY))
        path.addLine(to: CGPoint(x: 0, y: rect.maxY))
        path.addLine(to: CGPoint(x: 0, y: corner))
        path.closeSubpath()
        return path
    }
}

struct VelvetEngraving: View {
    let school: VelvetSchool

    var body: some View {
        Canvas { context, size in
            let side = min(size.width, size.height)
            guard side > 0 else { return }
            context.translateBy(x: (size.width-side)/2, y: (size.height-side)/2)
            context.scaleBy(x: side/100, y: side/100)
            orbit(&context)
            switch school {
            case .ember: flame(&context)
            case .brine: crystal(&context)
            case .grove: sprig(&context)
            case .steel: blade(&context)
            }
        }
        .accessibilityHidden(true)
    }

    private func stroke(_ path: Path, _ c: inout GraphicsContext, _ weight: CGFloat = 1.7, _ alpha: Double = 1) {
        c.stroke(path, with: .color(school.ink.opacity(alpha)), style: StrokeStyle(lineWidth: weight, lineCap: .round, lineJoin: .round))
    }

    private func points(_ pairs: [(CGFloat, CGFloat)], closed: Bool = false) -> Path {
        var path = Path()
        for (index, pair) in pairs.enumerated() {
            let p = CGPoint(x: pair.0, y: pair.1)
            if index == 0 { path.move(to: p) } else { path.addLine(to: p) }
        }
        if closed { path.closeSubpath() }
        return path
    }

    private func orbit(_ c: inout GraphicsContext) {
        let ring = Path(ellipseIn: CGRect(x: 10, y: 10, width: 80, height: 80))
        c.stroke(ring, with: .color(school.ink.opacity(0.35)), style: StrokeStyle(lineWidth: 0.75, dash: [1, 2]))
        for i in 0..<4 {
            var axis = c
            axis.translateBy(x: 50, y: 50)
            axis.rotate(by: .degrees(Double(i) * 90))
            stroke(points([(0, -44), (0, -49)]), &axis, 1)
        }
    }

    private func flame(_ c: inout GraphicsContext) {
        var path = Path()
        path.move(to: CGPoint(x: 56, y: 13))
        path.addQuadCurve(to: CGPoint(x: 36, y: 39), control: CGPoint(x: 55, y: 28))
        path.addQuadCurve(to: CGPoint(x: 23, y: 58), control: CGPoint(x: 27, y: 48))
        path.addQuadCurve(to: CGPoint(x: 46, y: 83), control: CGPoint(x: 20, y: 77))
        path.addQuadCurve(to: CGPoint(x: 72, y: 74), control: CGPoint(x: 65, y: 87))
        path.addQuadCurve(to: CGPoint(x: 74, y: 41), control: CGPoint(x: 85, y: 58))
        path.addQuadCurve(to: CGPoint(x: 65, y: 53), control: CGPoint(x: 73, y: 48))
        path.addQuadCurve(to: CGPoint(x: 56, y: 13), control: CGPoint(x: 69, y: 30))
        stroke(path, &c, 2.4)
        var core = Path()
        core.move(to: CGPoint(x: 45, y: 76))
        core.addQuadCurve(to: CGPoint(x: 40, y: 56), control: CGPoint(x: 32, y: 67))
        core.addQuadCurve(to: CGPoint(x: 53, y: 35), control: CGPoint(x: 51, y: 45))
        core.addQuadCurve(to: CGPoint(x: 52, y: 64), control: CGPoint(x: 62, y: 50))
        core.addQuadCurve(to: CGPoint(x: 65, y: 60), control: CGPoint(x: 57, y: 64))
        core.addQuadCurve(to: CGPoint(x: 52, y: 77), control: CGPoint(x: 67, y: 71))
        stroke(core, &c, 1.65)
        for i in 0..<4 {
            let k = CGFloat(i) * 3
            stroke(points([(27+k, 58+k/2), (36+k/2, 46+k/3)]), &c, 0.75, 0.7)
        }
    }

    private func crystal(_ c: inout GraphicsContext) {
        stroke(points([(50,15),(72,32),(80,61),(56,83),(27,71),(22,42)], closed:true), &c, 2.3)
        stroke(points([(50,15),(40,42),(22,42)]), &c)
        stroke(points([(72,32),(59,42),(40,42),(46,65),(56,83)]), &c)
        stroke(points([(59,42),(67,59),(80,61)]), &c)
        stroke(points([(27,71),(46,65),(67,59),(56,83)]), &c)
        stroke(points([(22,42),(46,65),(59,42),(50,15)]), &c, 0.8, 0.85)
        for i in 0..<5 {
            let k = CGFloat(i) * 2.6
            stroke(points([(30+k, 66-k*0.25),(25+k, 52-k*0.5)]), &c, 0.8, 0.65)
        }
    }

    private func sprig(_ c: inout GraphicsContext) {
        stroke(points([(25,80),(36,68),(47,53),(58,38),(70,18)]), &c, 2.6)
        for (x,y,flip) in [(34.0,70.0,false),(42,60,true),(50,49,false),(57,39,true),(63,29,false)] {
            let dir = flip ? 1.0 : -1.0
            let end = CGPoint(x: x+dir*13, y: y-18)
            var leaf = Path()
            leaf.move(to: CGPoint(x:x,y:y))
            leaf.addQuadCurve(to:end,control:CGPoint(x:x+dir*13,y:y-3))
            leaf.addQuadCurve(to:CGPoint(x:x,y:y),control:CGPoint(x:x+dir*1.5,y:y-17))
            stroke(leaf, &c, 1.5)
            stroke(points([(x,y),(end.x,end.y)]), &c, 0.65)
        }
        stroke(points([(32,77),(39,81),(43,77)]), &c, 1.2)
    }

    private func blade(_ c: inout GraphicsContext) {
        var steel = Path()
        steel.move(to: CGPoint(x:24,y:70))
        steel.addQuadCurve(to: CGPoint(x:51,y:24),control: CGPoint(x:28,y:44))
        steel.addLine(to: CGPoint(x:72,y:13))
        steel.addLine(to: CGPoint(x:50,y:58))
        steel.addLine(to: CGPoint(x:40,y:59))
        steel.addLine(to: CGPoint(x:34,y:71))
        steel.closeSubpath()
        stroke(steel, &c, 2.4)
        stroke(points([(34,71),(30,83),(22,87),(18,82),(24,70)], closed:true), &c, 2.1)
        stroke(points([(30,64),(56,30),(67,19)]), &c, 1)
        for i in 0..<5 {
            let k = CGFloat(i) * 2.9
            stroke(points([(43+k,52-k*1.55),(48+k,47-k*1.55)]), &c, 0.8, 0.65)
        }
        c.fill(Path(ellipseIn: CGRect(x:24.6,y:75.5,width:2.4,height:2.4)),with:.color(school.ink))
    }
}

struct VelvetCardPrint: View {
    let card: VelvetCard
    var marker: String?
    var selected = false

    var body: some View {
        GeometryReader { bounds in
            let small = bounds.size.width < 112
            ZStack {
                VelvetPaper().fill(LinearGradient(colors: [card.school.tint, card.school.tint.opacity(0.87)], startPoint: .topLeading, endPoint: .bottomTrailing))
                ruledPaper()
                VStack(spacing: 0) {
                    HStack(alignment: .top) {
                        Text("\(card.power)").font(BHType.display(small ? 19 : 23))
                        Spacer()
                        if let marker {
                            Image(systemName: marker).font(.system(size: 12, weight: .semibold))
                        } else {
                            Image(systemName: card.school.symbol).font(.system(size: 12, weight: .medium))
                        }
                    }
                    .frame(height: small ? 19 : 23)
                    VelvetEngraving(school: card.school)
                        .padding(.horizontal, small ? 5 : 10)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(card.school.title.uppercased())
                            .font(BHType.mono(small ? 7 : 8)).tracking(1.6)
                        Text(card.name)
                            .font(BHType.display(small ? 14 : 18))
                            .lineLimit(1).minimumScaleFactor(0.62)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .foregroundStyle(card.school.ink)
                .padding(small ? 8 : 10)
            }
            .clipShape(VelvetPaper())
            .overlay {
                if selected { VelvetPaper().strokeBorderLike(BHInk.white, width: 2.4) }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(card.name), \(card.school.title), base \(card.power). \(card.rule)")
    }

    private func ruledPaper() -> some View {
        Canvas { ctx, size in
            var lines = Path()
            var x: CGFloat = -size.height
            while x < size.width {
                lines.move(to: CGPoint(x:x,y:size.height))
                lines.addLine(to: CGPoint(x:x+size.height,y:0))
                x += 4
            }
            ctx.stroke(lines, with: .color(card.school.ink.opacity(0.09)), lineWidth: 0.5)
            let inner = CGRect(origin: .zero, size: size).insetBy(dx:4.5,dy:4.5)
            ctx.stroke(Path(inner), with: .color(card.school.ink.opacity(0.5)), lineWidth: 0.7)
        }
        .accessibilityHidden(true)
    }
}

private extension VelvetPaper {
    func strokeBorderLike(_ color: Color, width: CGFloat) -> some View {
        self.stroke(color, lineWidth: width * 2).clipShape(self)
    }
}

struct VelvetModalBar: View {
    let label: String
    let close: () -> Void
    var body: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: "suit.diamond.fill").font(.system(size: 10))
                Text(label.uppercased()).font(BHType.mono(10)).tracking(1.6)
            }.foregroundStyle(BHInk.ice)
            Spacer()
            Button(action: close) {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .semibold))
                    .frame(width: 44, height: 44)
                    .overlay { Rectangle().strokeBorder(BHInk.line, lineWidth: 1) }
            }
            .foregroundStyle(BHInk.white)
            .accessibilityLabel("Close")
        }
    }
}

struct VelvetCaption: View {
    let title: String
    var body: some View {
        Text(title.uppercased()).font(BHType.mono(10)).tracking(1.4).foregroundStyle(BHInk.muted)
    }
}

struct VelvetBannerCards: View {
    let cards: [VelvetCard]
    var body: some View {
        GeometryReader { proxy in
            let center = proxy.size.width * 0.5
            ForEach(Array(cards.prefix(3).enumerated()), id: \.element.id) { index, card in
                VelvetCardPrint(card: card)
                    .frame(width: 89, height: 117)
                    .rotationEffect(.degrees(Double(index-1) * 14))
                    .position(x: center + CGFloat(index-1) * 59, y: 70 + CGFloat(abs(index-1)) * 8)
            }
        }
        .frame(height: 126)
        .accessibilityHidden(true)
    }
}
