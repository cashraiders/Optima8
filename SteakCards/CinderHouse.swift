import SwiftUI
import Combine
import UIKit

struct CinderHouseBook: Codable {
    var points = 0
    var reputation = 0
    var shiftCount = 0
    var served = 0
    var perfect = 0
    var trials = 0
    var trialWins = 0
    var activeTrial: VelvetDealSlip?
    var trainingCount = 0
    var dailyCount = 0
    var deckIDs: [String] = []
    var activeChef = "mara"
    var chefLevels: [String: Int] = [:]
    var activeDecor = "midnight"
    var completedOnboarding = false
    var haptics = true
    var dispatchAwards: [String] = []
    var seasonIndex = 0
    var chapterBaseline: [String: Int] = [:]
    var claimedCourses: Set<String> = []
    var finishedSeasons: Set<String> = []
    var history: [BHHouseReceipt] = []
    var rank: Int { min(30, 1 + reputation / 110) }
    var chefLevel: Int { chefLevels[activeChef, default: 1] }

    func rankName() -> String {
        switch rank {
        case 1...2: return "Commis"
        case 3...5: return "Line cook"
        case 6...9: return "Sous chef"
        case 10...16: return "Chef de cuisine"
        default: return "House legend"
        }
    }

    func progressToRank() -> Double { rank >= 30 ? 1 : Double(reputation % 110) / 110 }
    func remainingRep() -> Int { rank >= 30 ? 0 : 110 - reputation % 110 }
    func level(of chef: BHClubChef) -> Int { chefLevels[chef.id, default: 1] }
    func selectedChef() -> BHClubChef { BHClubChef.roster.first { $0.id == activeChef } ?? .mara() }
    func selectedFinish() -> BHHouseFinish { BHHouseFinish.catalog.first { $0.id == activeDecor } ?? .midnight() }
    func hasClaimedDispatch(_ id: String) -> Bool { dispatchAwards.contains(id) }
    func activeChapter() -> BHClubSeason { BHClubSeason.chapters[min(max(0, seasonIndex), BHClubSeason.chapters.count - 1)] }
    func chapterDidFinish() -> Bool { finishedSeasons.contains(activeChapter().id) }
    func settledCourses(_ ch: BHClubSeason) -> Int { ch.courses.filter { claimedCourses.contains($0.id) }.count }
    func hasEarned(_ course: BHClubCourse) -> Bool { courseProgress(course) >= course.goal }
    func courseProgress(_ course: BHClubCourse) -> Int {
        let start = chapterBaseline[course.metric.rawValue, default: 0]
        return min(course.goal,max(0, course.metric.count(in: self) - start))
    }
    func sessionTotals() -> [String: Int] {
        Dictionary(uniqueKeysWithValues: BHCourseMetric.allCases.map { ($0.rawValue, $0.count(in: self)) })
    }
}

struct BHHouseReceipt: Codable, Identifiable {
    var id = UUID()
    let date: Date
    let title: String
    let note: String
    let delta: Int
    let icon: String
}

struct BHClubChef: Identifiable {
    let id: String
    let name: String
    let specialty: String
    let benefit: String
    let wins: Int
    let symbol: String
    static let roster = [mara(), remy(), ivo(), june()]
    static func mara() -> Self { .init(id:"mara",name:"Mara Vale",specialty:"Grill captain",benefit:"+2 points for each perfect plate.",wins:0,symbol:"flame") }
    static func remy() -> Self { .init(id:"remy",name:"Remy Park",specialty:"Service lead",benefit:"+2 points for each served ticket.",wins:1,symbol:"bell") }
    static func ivo() -> Self { .init(id:"ivo",name:"Ivo Reed",specialty:"Card sharp",benefit:"+8 points for every trial win.",wins:3,symbol:"suit.diamond") }
    static func june() -> Self { .init(id:"june",name:"June Ames",specialty:"Expediter",benefit:"+10 points for a three-ticket service.",wins:5,symbol:"timer") }
    func unlocked(in book: CinderHouseBook) -> Bool { book.trialWins >= wins }
    func trainingCost(in book: CinderHouseBook) -> Int { 45 * book.level(of: self) }
    func serviceTip(served: Int, perfect: Int) -> Int {
        switch id {
        case "mara": return perfect * 2
        case "remy": return served * 2
        case "june": return served >= 3 ? 10 : 0
        default: return 0
        }
    }
    func trialTip(won: Bool) -> Int { id == "ivo" && won ? 8 : 0 }
}

struct BHHouseFinish: Identifiable {
    let id: String
    let name: String
    let number: Int
    let wins: Int?
    let seasonID: String?
    static let catalog = [midnight(), blueprint(), nickel(), velvet()] + BHClubSeason.chapters.enumerated().map { seasonFinish($0.offset, chapter:$0.element) }
    static func midnight() -> Self { .init(id:"midnight",name:"Midnight enamel",number:0,wins:0,seasonID:nil) }
    static func blueprint() -> Self { .init(id:"blueprint",name:"Blueprint linen",number:1,wins:1,seasonID:nil) }
    static func nickel() -> Self { .init(id:"nickel",name:"Nickel chevron",number:2,wins:3,seasonID:nil) }
    static func velvet() -> Self { .init(id:"velvet",name:"Blue velvet",number:3,wins:6,seasonID:nil) }
    static func seasonFinish(_ n: Int, chapter: BHClubSeason) -> Self {
        .init(id:"finish-"+chapter.id,name:chapter.finish,number:n+4,wins:nil,seasonID:chapter.id)
    }
    static func palette(_ index: Int) -> (Color,Color) {
        let hues = [0.628,0.603,0.556,0.675,0.643,0.580,0.620,0.540,0.658,0.600,0.625,0.648,0.676,0.591,0.560,0.641]
        let hue = hues[abs(index) % hues.count]
        return (Color(hue:hue,saturation:0.60,brightness:0.21), Color(hue:hue,saturation:0.66,brightness:0.53+Double(index%3)*0.07))
    }
    func unlocked(in book: CinderHouseBook) -> Bool {
        if let wins { return book.trialWins >= wins }
        return seasonID.map { book.finishedSeasons.contains($0) } ?? false
    }
    func requirement() -> String {
        if let wins { return wins == 0 ? "House original" : "\(wins) trial win\(wins == 1 ? "" : "s")" }
        return BHClubSeason.chapters.first { $0.id == seasonID }.map { "Complete " + $0.title } ?? "Season reward"
    }
}

@MainActor
final class CinderHouseStore: ObservableObject {
    @Published private(set) var book: CinderHouseBook {
        didSet { persist() }
    }
    var dispatch: BlueWireDispatch?
    private let defaults: UserDefaults
    private let key = "bluehour.house.book.v1"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey:key), let book = try? JSONDecoder().decode(CinderHouseBook.self,from:data) {
            self.book = book
        } else { book = CinderHouseBook() }
    }

    private func persist() {
        if let bytes = try? JSONEncoder().encode(book) { defaults.set(bytes,forKey:key) }
    }

    func welcome() { book.completedOnboarding = true }
    func setHaptics(_ value: Bool) { book.haptics = value }
    func feedback() {
        if book.haptics { UIImpactFeedbackGenerator(style:.light).impactOccurred() }
    }
    func saveDeck(_ ids: [String]) { book.deckIDs = ids }

    func serviceReward(points: Int, served: Int, perfect: Int) -> Int {
        let tickets = min(3,max(0,served))
        let exact = min(tickets,max(0,perfect))
        let tip = book.selectedChef().serviceTip(served:tickets,perfect:exact)
        return max(0,points) + tip + dispatchReward(for:tickets,book:book)
    }

    private func dispatchReward(for served: Int, book: CinderHouseBook) -> Int {
        guard let dispatch, served >= dispatch.target, !book.hasClaimedDispatch(dispatch.id) else { return 0 }
        return dispatch.bonus
    }

    func finishService(points: Int, served: Int, perfect: Int) {
        var next = book
        let tickets = min(3,max(0,served))
        let exact = min(tickets,max(0,perfect))
        let tip = next.selectedChef().serviceTip(served:tickets,perfect:exact)
        let bonus = dispatchBonus(for:tickets,book:&next)
        let payout = serviceReward(points:points,served:tickets,perfect:exact)
        next.served += tickets
        next.perfect += exact
        next.shiftCount += 1
        next.reputation += 20 + tickets * 8 + exact * 4
        next.points += payout
        var note = "\(tickets) served · \(exact) perfect"
        if tip > 0 { note += " · +\(tip) chef" }
        if bonus > 0 { note += " · +\(bonus) dispatch" }
        record(&next, title:"Service \(next.shiftCount)",note:note,delta:payout,icon:"flame")
        book = next
        feedback()
    }

    private func dispatchBonus(for served: Int, book: inout CinderHouseBook) -> Int {
        guard let dispatch, dispatchReward(for:served,book:book) > 0 else { return 0 }
        book.dispatchAwards.append(dispatch.id)
        book.dailyCount += 1
        return dispatch.bonus
    }

    func openTrial(_ slip: VelvetDealSlip) {
        guard book.activeTrial == nil else { return }
        book.activeTrial = slip
    }

    func recordTrial(_ slip: VelvetDealSlip, game: VelvetMatch) -> Int? {
        guard let current = book.activeTrial, current.id == slip.id else { return nil }
        if let banked = current.bankedPoints { return banked }
        var next = book
        next.activeTrial = slip
        if game.finished {
            let banked = creditTrial(points: game.payout(), won: game.won, book: &next)
            next.activeTrial?.bankedPoints = banked
            book = next
            feedback()
            return banked
        }
        book = next
        return nil
    }

    func closeTrial(_ id: UUID) {
        guard book.activeTrial?.id == id else { return }
        book.activeTrial = nil
    }

    func finishTrial(points: Int, won: Bool) {
        var next = book
        _ = creditTrial(points: points, won: won, book: &next)
        book = next
        feedback()
    }

    private func creditTrial(points: Int, won: Bool, book next: inout CinderHouseBook) -> Int {
        next.trials += 1
        if won { next.trialWins += 1 }
        let payout = max(0,points) + next.selectedChef().trialTip(won:won)
        next.points += payout
        next.reputation += won ? 30 : 8
        record(&next,title:won ? "Table victory" : "Table closed",note:"Card trial \(next.trials)",delta:payout,icon:"suit.diamond")
        return payout
    }

    func chooseChef(_ chef: BHClubChef) {
        guard chef.unlocked(in:book) else { return }
        book.activeChef = chef.id
        feedback()
    }

    func train(_ chef: BHClubChef) {
        let cost = chef.trainingCost(in:book)
        let level = book.level(of:chef)
        guard chef.unlocked(in:book), level < 6, book.points >= cost else { return }
        var next = book
        next.chefLevels[chef.id] = level+1
        next.points -= cost
        next.trainingCount += 1
        record(&next,title:"Chef training",note:"\(chef.name) · Level \(level+1)",delta:-cost,icon:"arrow.up.right")
        book = next
        feedback()
    }

    func decorate(_ finish: BHHouseFinish) {
        guard finish.unlocked(in:book) else { return }
        book.activeDecor = finish.id
        feedback()
    }

    func claim(_ course: BHClubCourse) {
        let chapter = book.activeChapter()
        guard chapter.courses.contains(where: { $0.id == course.id }), book.hasEarned(course), !book.claimedCourses.contains(course.id) else { return }
        var next = book
        next.claimedCourses.insert(course.id)
        next.points += course.reward
        record(&next,title:course.title,note:chapter.title,delta:course.reward,icon:"flag.checkered")
        if next.settledCourses(chapter) == chapter.courses.count { next.finishedSeasons.insert(chapter.id) }
        book = next
        feedback()
    }

    func advanceSeason() {
        guard book.chapterDidFinish(), book.seasonIndex + 1 < BHClubSeason.chapters.count else { return }
        var next = book
        next.seasonIndex += 1
        next.chapterBaseline = next.sessionTotals()
        book = next
        feedback()
    }

    private func record(_ b: inout CinderHouseBook, title: String, note: String, delta: Int, icon: String) {
        b.history.insert(BHHouseReceipt(date:Date(),title:title,note:note,delta:delta,icon:icon),at:0)
        b.history = Array(b.history.prefix(60))
    }
}
