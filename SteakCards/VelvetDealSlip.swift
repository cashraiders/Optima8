import Foundation

struct VelvetDealSlip: Codable, Equatable, Identifiable {
    let id: UUID
    let tableID: String
    let openingDeck: [String]
    private(set) var actions: [VelvetDealMark]
    var bankedPoints: Int?

    init(table: VelvetTable, deck: [VelvetCard]) {
        id = UUID()
        tableID = table.id
        openingDeck = deck.map(\.id)
        actions = []
        bankedPoints = nil
    }

    mutating func recordPlay(_ id: String) {
        actions.append(VelvetDealMark(verb: "serve", cardID: id))
    }

    mutating func recordRedraw(_ id: String) {
        actions.append(VelvetDealMark(verb: "redraw", cardID: id))
    }

    func replay() -> VelvetMatch? {
        guard let table = VelvetTableBook.tables.first(where: { $0.id == tableID }),
              openingDeck.count == VelvetCodex.deckSize,
              Set(openingDeck).count == VelvetCodex.deckSize,
              actions.count <= table.requests.count + 1 else { return nil }
        let cards = openingDeck.compactMap(VelvetCodex.card)
        guard cards.count == VelvetCodex.deckSize else { return nil }
        var game = VelvetMatch(table: table, orderedDeck: cards)
        for action in actions {
            guard action.apply(to: &game) else { return nil }
        }
        guard bankedPoints == nil || game.finished else { return nil }
        return game
    }
}

struct VelvetDealMark: Codable, Equatable {
    let verb: String
    let cardID: String

    func apply(to match: inout VelvetMatch) -> Bool {
        switch verb {
        case "serve": return match.serve(cardID)
        case "redraw": return match.redraw(cardID)
        default: return false
        }
    }
}
