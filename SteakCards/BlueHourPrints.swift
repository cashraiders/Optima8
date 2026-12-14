import SwiftUI

enum BHPrintStyle { case duel, deck }

struct BHCardPrint: View {
    let style: BHPrintStyle
    var body: some View {
        Canvas { context, size in
            var c = context
            let factor = max(size.width / 185, size.height / 97)
            c.translateBy(x: (size.width - 185 * factor) / 2, y: (size.height - 97 * factor) / 2)
            c.scaleBy(x: factor, y: factor)
            switch style {
            case .duel: printDuel(in: c)
            case .deck: printDeck(in: c)
            }
        }.accessibilityHidden(true)
    }

    private func ink(_ red: Double, _ green: Double, _ blue: Double) -> Color {
        Color(red: red/255, green: green/255, blue: blue/255)
    }

    private func wash(_ c: GraphicsContext, _ first: Color, _ last: Color) {
        c.fill(Path(CGRect(x: -110, y: -70, width: 410, height: 245)),
               with: .linearGradient(Gradient(colors: [first,last]), startPoint: .zero, endPoint: CGPoint(x: 180,y: 97)))
    }

    private func ruling(_ c: GraphicsContext, tint: Color, step: Int) {
        var path = Path()
        for x in stride(from: -150, through: 320, by: step) {
            path.move(to: CGPoint(x: x, y: -20))
            path.addLine(to: CGPoint(x: x-92,y: 130))
        }
        c.stroke(path, with: .color(tint), lineWidth: 0.45)
    }

    private func printDuel(in c: GraphicsContext) {
        wash(c, ink(54,73,125), ink(31,43,84))
        ruling(c, tint: BHInk.ice.opacity(0.13), step: 5)
        printCard(in: c, x: 91, y: 62, rotation: -24, kind: 1)
        printCard(in: c, x: 117, y: 59, rotation: 13, kind: 0)
    }

    private func printDeck(in c: GraphicsContext) {
        wash(c, ink(53,76,151), ink(28,48,107))
        ruling(c, tint: BHInk.ice.opacity(0.13), step: 6)
        for i in 0..<4 {
            printCard(in: c, x: CGFloat(80+i*6), y: CGFloat(76-i*5), rotation: -27+Double(i)*4, kind: 2)
        }
    }

    private func printCard(in context: GraphicsContext, x: CGFloat, y: CGFloat, rotation: Double, kind: Int) {
        var c = context
        c.translateBy(x: x,y: y)
        c.rotate(by: .degrees(rotation))
        let paper = kind == 2 ? ink(164,195,244) : ink(228,232,224)
        let blue = ink(33,53,101)
        let rect = CGRect(x: -31,y: -46,width: 62,height: 92)
        c.fill(Path(roundedRect: rect.offsetBy(dx: 2,dy: 3), cornerRadius: 3),with: .color(.black.opacity(0.46)))
        c.fill(Path(roundedRect: rect,cornerRadius: 3),with: .color(paper))
        c.stroke(Path(roundedRect: rect.insetBy(dx: 2.8,dy: 2.8), cornerRadius: 2),with: .color(blue),lineWidth: 0.8)
        if kind == 2 { printReverse(in: c, ink: blue) } else { printFace(in: c, ink: blue, knife: kind == 0) }
    }

    private func printReverse(in c: GraphicsContext, ink: Color) {
        let inset = CGRect(x: -25,y: -40,width: 50,height: 80)
        c.fill(Path(inset),with: .color(ink))
        var local = c
        local.clip(to: Path(inset))
        let pale = BHInk.ice
        for radius in stride(from: 4, through: 72, by: 4) {
            let r = CGFloat(radius)
            local.stroke(diamond(width: r, height: r*1.35),with: .color(pale.opacity(0.8)),lineWidth: 0.75)
        }
        local.fill(diamond(width: 11,height: 15), with: .color(pale))
        local.fill(diamond(width: 5,height: 8), with: .color(ink))
    }

    private func diamond(width: CGFloat, height: CGFloat) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: 0,y: -height))
        p.addLine(to: CGPoint(x: width,y: 0))
        p.addLine(to: CGPoint(x: 0,y: height))
        p.addLine(to: CGPoint(x: -width,y: 0))
        p.closeSubpath()
        return p
    }

    private func printFace(in c: GraphicsContext, ink: Color, knife: Bool) {
        for angle in [0.0, 180.0] {
            var end = c
            end.rotate(by: .degrees(angle))
            end.draw(Text(knife ? "A" : "K").font(.custom("BarlowCondensed-Bold",size: 14)).foregroundStyle(ink), at: CGPoint(x: -20,y: -32))
            end.translateBy(x: -20,y: -22)
            end.fill(diamond(width: 2.6,height: 4),with: .color(ink))
        }
        if knife {
            for angle in [-31.0, 31.0] {
                var knifeContext = c
                knifeContext.rotate(by: .degrees(angle))
                knifeContext.fill(bladePath(), with: .color(ink))
                knifeContext.fill(Path(roundedRect: CGRect(x:-1.6,y:6,width:3.2,height:13),cornerRadius:1.2),with: .color(ink))
            }
        } else {
            c.fill(diamond(width: 12,height: 19),with: .color(ink))
        }
    }

    private func bladePath() -> Path {
        Path { p in
            p.move(to: CGPoint(x: -1.6,y: 5))
            p.addLine(to: CGPoint(x: -1.6,y: -24))
            p.addQuadCurve(to: CGPoint(x: 4,y: 3), control: CGPoint(x: 7,y: -13))
            p.addLine(to: CGPoint(x: 1.5,y: 5))
            p.closeSubpath()
        }
    }
}

struct BHDecorPrint: View {
    let index: Int
    var body: some View {
        Canvas { c, size in
            let w = size.width, h = size.height
            let tint = BHHouseFinish.palette(index)
            c.fill(Path(CGRect(origin: .zero,size:size)), with:.linearGradient(Gradient(colors: [tint.0,tint.1]), startPoint: .zero, endPoint: CGPoint(x:w,y:h)))
            for i in 0..<38 {
                let t = CGFloat(i) / 37
                var p = Path()
                switch index % 4 {
                case 0:
                    p.move(to: CGPoint(x:w*t*1.6-w*0.4,y:0))
                    p.addQuadCurve(to: CGPoint(x:w*(t*1.4-0.18),y:h), control: CGPoint(x:w*t*1.4+w*0.15,y:h*0.67))
                case 1:
                    p.addEllipse(in: CGRect(x:w*0.72-w*t,y:h*0.58-w*t,width:2*w*t,height:2*w*t))
                case 2:
                    p.move(to: CGPoint(x:0,y:h*t*2))
                    p.addLine(to: CGPoint(x:w*0.63,y:h*t*2-h*0.8))
                    p.addLine(to: CGPoint(x:w,y:h*t*2-h*0.25))
                default:
                    p.move(to: CGPoint(x:w*t*1.6-w*0.3,y:0))
                    p.addLine(to: CGPoint(x:w*(1.15-t*1.6),y:h))
                }
                c.stroke(p,with:.color(BHInk.ice.opacity(i % 5 == 0 ? 0.45 : 0.2)),lineWidth:i % 5 == 0 ? 1.15 : 0.65)
            }
        }.accessibilityHidden(true)
    }
}
