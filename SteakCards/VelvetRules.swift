import Foundation

enum VelvetSchool: String, CaseIterable, Identifiable, Codable {
    case ember, brine, grove, steel

    var id: String { rawValue }
    var title: String { rawValue.capitalized }

    var symbol: String {
        switch self {
        case .ember: return "flame"
        case .brine: return "drop"
        case .grove: return "leaf"
        case .steel: return "diamond"
        }
    }
}

struct VelvetCard: Identifiable, Equatable {
    let id: String
    let name: String
    let school: VelvetSchool
    let power: Int
    let ability: VelvetAbility
    let strength: Int
    let wins: Int

    var unlockLabel: String { wins == 0 ? "House issue" : "\(wins) trial win\(wins == 1 ? "" : "s")" }
    var rule: String { ability.explain(strength) }
}

enum VelvetAbility: String, CaseIterable {
    case opener, closer, match, counterpoint, echo, contrast, encore, discovery, reserve, comeback, procession, firstHalf, secondHalf, afterMatch, middle, cleanSlate

    func explain(_ amount: Int) -> String {
        let when: String
        switch self {
        case .opener: when = "on the opening course"
        case .closer: when = "on the final course"
        case .match: when = "when the guest requests this suit"
        case .counterpoint: when = "when the guest requests a different suit"
        case .echo: when = "after a card of the same suit"
        case .contrast: when = "after a card of a different suit"
        case .encore: when = "if you have served this suit before"
        case .discovery: when = "the first time you serve this suit"
        case .reserve: when = "if you have kept your redraw"
        case .comeback: when = "if you are below the target pace"
        case .procession: when = "after two different suits in a row"
        case .firstHalf: when = "on either of the first two courses"
        case .secondHalf: when = "on either of the last two courses"
        case .afterMatch: when = "after a course that matched the guest"
        case .middle: when = "on a course between the first and last"
        case .cleanSlate: when = "after you use your redraw"
        }
        return "+\(amount) \(when)."
    }

    func applies(to card: VelvetCard, game: VelvetMatch) -> Bool {
        switch self {
        case .opener: return game.history.isEmpty
        case .closer: return game.course == game.table.requests.count
        case .match: return card.school == game.request
        case .counterpoint: return card.school != game.request
        case .echo: return game.history.last?.school == card.school
        case .contrast: return game.history.last.map { $0.school != card.school } ?? false
        case .encore: return game.history.contains { $0.school == card.school }
        case .discovery: return !game.history.contains { $0.school == card.school }
        case .reserve: return game.hasRedraw
        case .comeback: return game.isBehindPace()
        case .procession: return game.hasVariedPair()
        case .firstHalf: return game.course <= 2
        case .secondHalf: return game.course > game.table.requests.count - 2
        case .afterMatch: return game.history.last?.matched == true
        case .middle: return game.course > 1 && game.course < game.table.requests.count
        case .cleanSlate: return !game.hasRedraw
        }
    }
}

enum VelvetHouseRule: String {
    case welcome, precision, variety, signature, finalCut, afterHours, doubleDown, overture, secondWind, critic

    var title: String {
        switch self {
        case .welcome: return "House welcome"
        case .precision: return "Perfect pairing"
        case .variety: return "Changing tastes"
        case .signature: return "House signature"
        case .finalCut: return "Grand finale"
        case .afterHours: return "Second sitting"
        case .doubleDown: return "Double portion"
        case .overture: return "First impression"
        case .secondWind: return "Second wind"
        case .critic: return "The critic"
        }
    }

    var text: String {
        switch self {
        case .welcome: return "Your first card earns 2 extra points."
        case .precision: return "Every suit match earns 2 extra points."
        case .variety: return "Changing suits between courses earns 2 extra points."
        case .signature: return "The guest’s first requested suit earns 2 extra points on any course."
        case .finalCut: return "Your last card earns 4 extra points."
        case .afterHours: return "Each of the last two courses earns 2 extra points."
        case .doubleDown: return "Serving the same suit twice in a row earns 3 extra points."
        case .overture: return "Cards on the first two courses earn 2 extra points."
        case .secondWind: return "Any card served after a redraw earns 1 extra point."
        case .critic: return "Serving a suit for the first time earns 2 extra points."
        }
    }

    func bonus(for card: VelvetCard, game: VelvetMatch) -> Int {
        switch self {
        case .welcome: return game.course == 1 ? 2 : 0
        case .precision: return game.request == card.school ? 2 : 0
        case .variety: return VelvetAbility.contrast.applies(to: card, game: game) ? 2 : 0
        case .signature: return game.table.requests.first == card.school ? 2 : 0
        case .finalCut: return game.course == game.table.requests.count ? 4 : 0
        case .afterHours: return VelvetAbility.secondHalf.applies(to: card, game: game) ? 2 : 0
        case .doubleDown: return VelvetAbility.echo.applies(to: card, game: game) ? 3 : 0
        case .overture: return game.course <= 2 ? 2 : 0
        case .secondWind: return game.hasRedraw ? 0 : 1
        case .critic: return VelvetAbility.discovery.applies(to: card, game: game) ? 2 : 0
        }
    }
}

struct VelvetTable: Identifiable, Equatable {
    let id: String
    let name: String
    let guest: String
    let requests: [VelvetSchool]
    let rule: VelvetHouseRule
    let target: Int
    let purse: Int
    let wins: Int
}

struct VelvetCourseValue: Equatable {
    let base: Int
    let pairing: Int
    let technique: Int
    let house: Int

    var total: Int { base + pairing + technique + house }
}

struct VelvetPlay: Identifiable {
    let id: Int
    let card: VelvetCard
    let request: VelvetSchool
    let value: VelvetCourseValue

    var school: VelvetSchool { card.school }
    var matched: Bool { school == request }
}

struct VelvetMatch {
    let table: VelvetTable
    private(set) var hand: [VelvetCard]
    private(set) var pile: [VelvetCard]
    private(set) var history: [VelvetPlay] = []
    private(set) var hasRedraw = true

    init(table: VelvetTable, orderedDeck: [VelvetCard]) {
        self.table = table
        hand = Array(orderedDeck.prefix(4))
        pile = Array(orderedDeck.dropFirst(4))
    }

    var course: Int { history.count + 1 }
    var finished: Bool { history.count >= table.requests.count }
    var score: Int { history.reduce(0) { $0 + $1.value.total } }
    var won: Bool { finished && score >= table.target }
    var request: VelvetSchool? { finished ? nil : table.requests[history.count] }
    var canRedraw: Bool { !finished && hasRedraw && !pile.isEmpty }
    var pairings: Int { history.filter(\.matched).count }

    func isBehindPace() -> Bool {
        score * table.requests.count < table.target * history.count
    }

    func hasVariedPair() -> Bool {
        guard history.count >= 2 else { return false }
        return history[history.count - 1].school != history[history.count - 2].school
    }

    func value(of card: VelvetCard) -> VelvetCourseValue {
        VelvetCourseValue(base: card.power, pairing: request == card.school ? 3 : 0,
                          technique: card.ability.applies(to: card, game: self) ? card.strength : 0,
                          house: table.rule.bonus(for: card, game: self))
    }

    func payout() -> Int {
        guard finished else { return 0 }
        return won ? table.purse + max(0, score - table.target) : max(2, pairings * 2)
    }

    mutating func redraw(_ id: String) -> Bool {
        guard canRedraw, let index = hand.firstIndex(where: { $0.id == id }) else { return false }
        let returned = hand[index]
        hand[index] = pile.removeFirst()
        pile.append(returned)
        hasRedraw = false
        return true
    }

    @discardableResult
    mutating func serve(_ id: String) -> Bool {
        guard let request, let index = hand.firstIndex(where: { $0.id == id }) else { return false }
        let card = hand.remove(at: index)
        let play = VelvetPlay(id: course, card: card, request: request, value: value(of: card))
        history.append(play)
        if !finished, !pile.isEmpty { hand.insert(pile.removeFirst(), at: index) }
        return true
    }
}
