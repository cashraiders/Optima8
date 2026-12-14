import Foundation

struct CinderKitchenIngredient: Identifiable, Hashable {
    let id: String
    let name: String
    let note: String
    let family: String
    let requiredRank: Int
    let requiredWins: Int

    func isUnlocked(rank: Int, wins: Int) -> Bool {
        rank >= requiredRank && wins >= requiredWins
    }
}

struct CinderKitchenRecipe: Identifiable, Hashable {
    let id: String
    let name: String
    let note: String
    let cut: String
    let region: String
    let ingredientID: String
    let requiredRank: Int
    let requiredWins: Int
    let isSpecial: Bool

    func isUnlocked(rank: Int, wins: Int) -> Bool {
        rank >= requiredRank && wins >= requiredWins
    }
}

enum CinderKitchenLibrary {
    static let indexedRecipes = Dictionary(uniqueKeysWithValues: recipes.map { ($0.id, $0) })
    static let indexedIngredients = Dictionary(uniqueKeysWithValues: ingredients.map { ($0.id, $0) })

    static func recipe(_ id: String) -> CinderKitchenRecipe? {
        indexedRecipes[id]
    }

    static func ingredient(_ id: String) -> CinderKitchenIngredient? {
        indexedIngredients[id]
    }

    static func openRecipes(rank: Int, wins: Int) -> [CinderKitchenRecipe] {
        recipes.filter { $0.isUnlocked(rank: rank, wins: wins) }
    }

    static func openIngredients(rank: Int, wins: Int) -> [CinderKitchenIngredient] {
        ingredients.filter { $0.isUnlocked(rank: rank, wins: wins) }
    }
}

enum CinderKitchenDoneness: String, Codable, CaseIterable {
    case rare = "Rare"
    case ruby = "Medium rare"
    case medium = "Medium"
    case deep = "Medium well"

    var target: Double {
        switch self {
        case .rare: 0.28
        case .ruby: 0.45
        case .medium: 0.63
        case .deep: 0.80
        }
    }
}

enum CinderKitchenStage: String, Codable {
    case ready, searing, finishing, receipt, report
}

struct CinderKitchenTicket: Identifiable, Codable, Equatable {
    let recipeID: String
    let doneness: CinderKitchenDoneness
    let choices: [String]
    let table: Int

    var id: String { "\(table)-\(recipeID)" }

    var recipe: CinderKitchenRecipe {
        CinderKitchenLibrary.recipe(recipeID) ?? CinderKitchenLibrary.houseRibeye()
    }

    var finish: CinderKitchenIngredient {
        CinderKitchenLibrary.ingredient(recipe.ingredientID) ?? CinderKitchenLibrary.seaSalt()
    }

    func isRestorable() -> Bool {
        guard let dish = CinderKitchenLibrary.recipe(recipeID), (1...14).contains(table),
              choices.count == 3, Set(choices).count == 3,
              choices.contains(dish.ingredientID) else { return false }
        return choices.allSatisfy { CinderKitchenLibrary.ingredient($0) != nil }
    }
}

struct CinderKitchenReceipt: Codable, Equatable {
    let recipeID: String
    let heat: Double
    let searScore: Int
    let matched: Bool
    let points: Int

    var perfect: Bool { searScore == 2 && matched }

    var verdict: String {
        if perfect { return "Chef’s kiss." }
        if searScore > 0 && matched { return "A fine plate." }
        if searScore == 2 { return "Beautiful sear." }
        return "Plate delivered."
    }

    func searFeedback(for ticket: CinderKitchenTicket) -> String {
        if searScore == 2 { return "On target" }
        return heat < ticket.doneness.target ? "Pulled early" : "Pulled late"
    }

    static func grade(heat: Double, target: Double, tolerance: Double) -> Int {
        let distance = abs(heat - target)
        if distance <= tolerance { return 2 }
        return distance <= tolerance + 0.12 ? 1 : 0
    }

    static func value(sear: Int, matched: Bool, special: Bool) -> Int {
        5 + sear * 5 + (matched ? 6 : 0) + (special ? 6 : 0)
    }

    func isConsistent(with ticket: CinderKitchenTicket, tolerance: Double) -> Bool {
        guard recipeID == ticket.recipeID, (0...1).contains(heat),
              searScore == Self.grade(heat: heat, target: ticket.doneness.target, tolerance: tolerance) else { return false }
        return points == Self.value(sear: searScore, matched: matched, special: ticket.recipe.isSpecial)
    }
}

struct CinderKitchenRaffle: RandomNumberGenerator {
    private var state: UInt64

    init(shiftNumber: Int) {
        state = UInt64(clamping: shiftNumber) &* 0xD6E8FEB86659FD93
    }

    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var value = state
        value = (value ^ (value >> 30)) &* 0xBF58476D1CE4E5B9
        value = (value ^ (value >> 27)) &* 0x94D049BB133111EB
        return value ^ (value >> 31)
    }
}

struct CinderKitchenShift: Codable, Equatable {
    let number: Int
    let chefLevel: Int
    let tickets: [CinderKitchenTicket]
    private(set) var stage: CinderKitchenStage = .ready
    private(set) var receipts: [CinderKitchenReceipt] = []
    private(set) var selectedID: String?
    private(set) var pulledHeat: Double?
    private(set) var heatStarted: Date?
    private(set) var heatOffset = 0.0
    private(set) var manualHeat = false

    var ticketIndex: Int {
        let completed = stage == .receipt || stage == .report ? receipts.count - 1 : receipts.count
        return min(max(0, completed), tickets.count - 1)
    }

    var ticket: CinderKitchenTicket { tickets[ticketIndex] }
    var points: Int { receipts.reduce(0) { $0 + $1.points } }
    var perfect: Int { receipts.filter(\.perfect).count }
    var tolerance: Double { 0.078 + 0.011 * Double(chefLevel - 1) }

    static func open(number: Int, rank: Int, wins: Int, chefLevel: Int) -> Self {
        var raffle = CinderKitchenRaffle(shiftNumber: number)
        let available = CinderKitchenLibrary.openRecipes(rank: max(1, rank), wins: max(0, wins))
        let pantry = CinderKitchenLibrary.openIngredients(rank: max(1, rank), wins: max(0, wins))
        let menu = drawMenu(number: number, available: available, raffle: &raffle)
        let tables = Array(1...14).shuffled(using: &raffle)
        let tickets = menu.enumerated().map { index, recipe in
            drawTicket(for: recipe, table: tables[index], pantry: pantry, raffle: &raffle)
        }
        return Self(number: number, chefLevel: min(6, max(1, chefLevel)), tickets: tickets)
    }

    private static func drawMenu(number: Int, available: [CinderKitchenRecipe], raffle: inout CinderKitchenRaffle) -> [CinderKitchenRecipe] {
        var standard = available.filter { !$0.isSpecial }.shuffled(using: &raffle)
        let premium = available.filter(\.isSpecial).shuffled(using: &raffle)
        if number == 1, let first = standard.firstIndex(where: { $0.id == "house-ribeye" }) {
            standard.swapAt(0, first)
        }
        var menu = Array(standard.prefix(3))
        if let special = premium.first, menu.count == 3 { menu[2] = special }
        return menu
    }

    private static func drawTicket(for recipe: CinderKitchenRecipe, table: Int, pantry: [CinderKitchenIngredient], raffle: inout CinderKitchenRaffle) -> CinderKitchenTicket {
        let other = pantry.filter { $0.id != recipe.ingredientID }.shuffled(using: &raffle)
        let choices = ([recipe.ingredientID] + other.prefix(2).map(\.id)).shuffled(using: &raffle)
        let doneness = CinderKitchenDoneness.allCases.randomElement(using: &raffle) ?? .medium
        return .init(recipeID: recipe.id, doneness: doneness, choices: choices, table: table)
    }

    func targetRange() -> ClosedRange<Double> {
        (ticket.doneness.target - tolerance)...(ticket.doneness.target + tolerance)
    }

    func heatPhase(at date: Date) -> Double {
        guard let heatStarted, !manualHeat else { return heatOffset }
        let elapsed = max(0, date.timeIntervalSince(heatStarted))
        return (heatOffset + elapsed / 3.5).truncatingRemainder(dividingBy: 2)
    }

    func heat(at date: Date) -> Double {
        if let pulledHeat { return pulledHeat }
        let phase = heatPhase(at: date)
        return phase > 1 ? 2 - phase : phase
    }

    mutating func startSear(at date: Date, manual: Bool) {
        guard stage == .ready else { return }
        stage = .searing
        heatOffset = 0
        manualHeat = manual
        heatStarted = manual ? nil : date
    }

    mutating func pauseSear(at date: Date) {
        guard stage == .searing, heatStarted != nil else { return }
        heatOffset = heatPhase(at: date)
        heatStarted = nil
    }

    mutating func resumeSear(at date: Date) {
        guard stage == .searing, heatStarted == nil, !manualHeat else { return }
        heatStarted = date
    }

    mutating func useManualHeat(at date: Date) {
        guard stage == .searing, !manualHeat else { return }
        let current = heat(at: date)
        heatOffset = current
        heatStarted = nil
        manualHeat = true
    }

    mutating func stepHeat() {
        guard stage == .searing, manualHeat else { return }
        let next = heatOffset + 0.075
        heatOffset = next > 1.01 ? 0 : min(1, next)
    }

    mutating func pullSear(at date: Date) {
        guard stage == .searing else { return }
        pulledHeat = heat(at: date)
        heatStarted = nil
        stage = .finishing
    }

    mutating func chooseFinish(_ id: String) {
        guard stage == .finishing, ticket.choices.contains(id) else { return }
        selectedID = id
    }

    mutating func servePlate() {
        guard stage == .finishing, let pulledHeat, let selectedID else { return }
        let searScore = CinderKitchenReceipt.grade(heat: pulledHeat, target: ticket.doneness.target, tolerance: tolerance)
        let matched = selectedID == ticket.recipe.ingredientID
        let value = CinderKitchenReceipt.value(sear: searScore, matched: matched, special: ticket.recipe.isSpecial)
        receipts.append(.init(recipeID: ticket.recipeID, heat: pulledHeat, searScore: searScore, matched: matched, points: value))
        stage = .receipt
    }

    mutating func advanceTicket() {
        guard stage == .receipt else { return }
        if receipts.count == tickets.count {
            stage = .report
            return
        }
        selectedID = nil
        pulledHeat = nil
        heatOffset = 0
        manualHeat = false
        stage = .ready
    }

    func isRestorable(number: Int) -> Bool {
        guard self.number == number, tickets.count == 3, (1...6).contains(chefLevel),
              Set(tickets.map(\.table)).count == tickets.count, tickets.allSatisfy({ $0.isRestorable() }),
              receipts.count <= tickets.count, controlsAreValid() else { return false }
        for (ticket, result) in zip(tickets, receipts) {
            if !result.isConsistent(with: ticket, tolerance: tolerance) { return false }
        }
        return stageIsValid()
    }

    private func controlsAreValid() -> Bool {
        guard (0..<2).contains(heatOffset) else { return false }
        if let pulledHeat, !(0...1).contains(pulledHeat) { return false }
        if manualHeat && heatStarted != nil { return false }
        if let selectedID, !ticket.choices.contains(selectedID) { return false }
        return true
    }

    private func stageIsValid() -> Bool {
        switch stage {
        case .report:
            return receipts.count == tickets.count && heatStarted == nil
        case .receipt:
            return !receipts.isEmpty && pulledHeat == receipts.last?.heat && selectedID != nil
        case .searing, .ready:
            return receipts.count < tickets.count && pulledHeat == nil && selectedID == nil
        case .finishing:
            return receipts.count < tickets.count && pulledHeat != nil && heatStarted == nil
        }
    }
}

enum CinderKitchenArchive {
    static let key = "blueHour.kitchen.shift.v1"

    static func saved(number: Int, defaults: UserDefaults = .standard) -> CinderKitchenShift? {
        guard let data = defaults.data(forKey: key),
              let shift = try? JSONDecoder().decode(CinderKitchenShift.self, from: data),
              shift.isRestorable(number: number) else { return nil }
        return shift
    }

    static func current(number: Int, rank: Int, wins: Int, chefLevel: Int) -> CinderKitchenShift {
        saved(number: number) ?? CinderKitchenShift.open(number: number, rank: rank, wins: wins, chefLevel: chefLevel)
    }

    static func hasOpenShift(shiftCount: Int) -> Bool {
        saved(number: shiftCount + 1) != nil
    }

    static func save(_ shift: CinderKitchenShift, defaults: UserDefaults = .standard) {
        guard let data = try? JSONEncoder().encode(shift) else { return }
        defaults.set(data, forKey: key)
    }

    static func clear(defaults: UserDefaults = .standard) {
        defaults.removeObject(forKey: key)
    }
}
