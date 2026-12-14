import Foundation

enum BHCourseMetric: String, CaseIterable {
    case served, shifts, perfect, trials, wins, reputation
    func count(in book: CinderHouseBook) -> Int {
        switch self {
        case .served: return book.served
        case .shifts: return book.shiftCount
        case .perfect: return book.perfect
        case .trials: return book.trials
        case .wins: return book.trialWins
        case .reputation: return book.reputation
        }
    }

    func instruction(_ amount: Int) -> String {
        switch self {
        case .served: return "Serve \(amount) ticket\(amount == 1 ? "" : "s")."
        case .shifts: return "Finish \(amount) kitchen shift\(amount == 1 ? "" : "s")."
        case .perfect: return "Plate \(amount) perfect order\(amount == 1 ? "" : "s")."
        case .trials: return "Play \(amount) card trial\(amount == 1 ? "" : "s")."
        case .wins: return "Win \(amount) card trial\(amount == 1 ? "" : "s")."
        case .reputation: return "Earn \(amount) reputation."
        }
    }

    func symbol() -> String {
        switch self {
        case .served: return "fork.knife"
        case .shifts: return "flame"
        case .perfect: return "scope"
        case .trials: return "rectangle.on.rectangle.angled"
        case .wins: return "suit.diamond"
        case .reputation: return "star"
        }
    }
}

struct BHClubCourse: Identifiable {
    let id: String
    let title: String
    let metric: BHCourseMetric
    let goal: Int
    let reward: Int
}

struct BHClubSeason: Identifiable {
    let id: String
    let title: String
    let venue: String
    let note: String
    let finish: String
    let courses: [BHClubCourse]
    static let chapters = [
        firstLight(), harborBlue(), velvetRope(), coldSmoke(), silverRail(), atlasClub(), rainCheck(), marbleHall(), neonMarket(), deepIndigo(), glacierLine(), blueJubilee()
    ]

    static func firstLight() -> Self {
        .init(id:"firstLight", title:"First Light", venue:"Opening night",
              note:"Raise the shutters on a new steak club. A full rail and your first card table await.", finish:"Founder's pinstripe",
              courses:[setThePass(), firstService(), cleanFinish(), pullUpAChair(), houseAdvantage(), openingReputation()])
    }

    private static func setThePass() -> BHClubCourse {
        .init(id:"firstLight/setThePass", title:"Set the pass", metric:.served, goal:1, reward:10)
    }
    private static func firstService() -> BHClubCourse {
        .init(id:"firstLight/firstService", title:"First service", metric:.shifts, goal:1, reward:13)
    }
    private static func cleanFinish() -> BHClubCourse {
        .init(id:"firstLight/cleanFinish", title:"Clean finish", metric:.perfect, goal:1, reward:16)
    }
    private static func pullUpAChair() -> BHClubCourse {
        .init(id:"firstLight/pullUpAChair", title:"Pull up a chair", metric:.trials, goal:1, reward:19)
    }
    private static func houseAdvantage() -> BHClubCourse {
        .init(id:"firstLight/houseAdvantage", title:"House advantage", metric:.wins, goal:1, reward:22)
    }
    private static func openingReputation() -> BHClubCourse {
        .init(id:"firstLight/openingReputation", title:"Opening reputation", metric:.reputation, goal:70, reward:25)
    }

    static func harborBlue() -> Self {
        .init(id:"harborBlue", title:"Harbor Blue", venue:"The waterfront",
              note:"Work the rush from the midnight ferry, then join the longshore table.", finish:"Harbor glass",
              courses:[ferryArrival(), wharfService(), pierSidePrecision(), docksideDraw(), captainsTable(), localFavorite()])
    }

    private static func ferryArrival() -> BHClubCourse {
        .init(id:"harborBlue/ferryArrival", title:"Ferry arrival", metric:.served, goal:4, reward:12)
    }
    private static func wharfService() -> BHClubCourse {
        .init(id:"harborBlue/wharfService", title:"Wharf service", metric:.shifts, goal:2, reward:15)
    }
    private static func pierSidePrecision() -> BHClubCourse {
        .init(id:"harborBlue/pierSidePrecision", title:"Pier-side precision", metric:.perfect, goal:2, reward:18)
    }
    private static func docksideDraw() -> BHClubCourse {
        .init(id:"harborBlue/docksideDraw", title:"Dockside draw", metric:.trials, goal:2, reward:21)
    }
    private static func captainsTable() -> BHClubCourse {
        .init(id:"harborBlue/captainsTable", title:"Captain's table", metric:.wins, goal:1, reward:24)
    }
    private static func localFavorite() -> BHClubCourse {
        .init(id:"harborBlue/localFavorite", title:"Local favorite", metric:.reputation, goal:95, reward:27)
    }

    static func velvetRope() -> Self {
        .init(id:"velvetRope", title:"Velvet Rope", venue:"The private room",
              note:"A private dining room opens its doors for a run of invitation-only suppers.", finish:"Velvet lattice",
              courses:[guestList(), secondSeating(), silkService(), afterDinnerDeal(), privateVictory(), wordOfMouth()])
    }

    private static func guestList() -> BHClubCourse {
        .init(id:"velvetRope/guestList", title:"Guest list", metric:.served, goal:6, reward:14)
    }
    private static func secondSeating() -> BHClubCourse {
        .init(id:"velvetRope/secondSeating", title:"Second seating", metric:.shifts, goal:2, reward:17)
    }
    private static func silkService() -> BHClubCourse {
        .init(id:"velvetRope/silkService", title:"Silk service", metric:.perfect, goal:3, reward:20)
    }
    private static func afterDinnerDeal() -> BHClubCourse {
        .init(id:"velvetRope/afterDinnerDeal", title:"After-dinner deal", metric:.trials, goal:2, reward:23)
    }
    private static func privateVictory() -> BHClubCourse {
        .init(id:"velvetRope/privateVictory", title:"Private victory", metric:.wins, goal:2, reward:26)
    }
    private static func wordOfMouth() -> BHClubCourse {
        .init(id:"velvetRope/wordOfMouth", title:"Word of mouth", metric:.reputation, goal:130, reward:29)
    }

    static func coldSmoke() -> Self {
        .init(id:"coldSmoke", title:"Cold Smoke", venue:"The smokehouse",
              note:"A charcoal house with a cold-blue sign trades slow service for precise finishes.", finish:"Hickory grain",
              courses:[smokeSignals(), emberWatch(), cleanEmbers(), lowStakesTable(), coalRoomChampion(), pitmastersCredit()])
    }

    private static func smokeSignals() -> BHClubCourse {
        .init(id:"coldSmoke/smokeSignals", title:"Smoke signals", metric:.served, goal:6, reward:16)
    }
    private static func emberWatch() -> BHClubCourse {
        .init(id:"coldSmoke/emberWatch", title:"Ember watch", metric:.shifts, goal:3, reward:19)
    }
    private static func cleanEmbers() -> BHClubCourse {
        .init(id:"coldSmoke/cleanEmbers", title:"Clean embers", metric:.perfect, goal:4, reward:22)
    }
    private static func lowStakesTable() -> BHClubCourse {
        .init(id:"coldSmoke/lowStakesTable", title:"Low-stakes table", metric:.trials, goal:2, reward:25)
    }
    private static func coalRoomChampion() -> BHClubCourse {
        .init(id:"coldSmoke/coalRoomChampion", title:"Coal room champion", metric:.wins, goal:1, reward:28)
    }
    private static func pitmastersCredit() -> BHClubCourse {
        .init(id:"coldSmoke/pitmastersCredit", title:"Pitmaster's credit", metric:.reputation, goal:145, reward:31)
    }

    static func silverRail() -> Self {
        .init(id:"silverRail", title:"Silver Rail", venue:"The dining car",
              note:"Serve a rolling supper on the overnight express. Cards come out after the last stop.", finish:"Brushed steel",
              courses:[allAboard(), nightCrossings(), silverService(), compartmentGame(), upperBerth(), lastStop()])
    }

    private static func allAboard() -> BHClubCourse {
        .init(id:"silverRail/allAboard", title:"All aboard", metric:.served, goal:7, reward:18)
    }
    private static func nightCrossings() -> BHClubCourse {
        .init(id:"silverRail/nightCrossings", title:"Night crossings", metric:.shifts, goal:3, reward:21)
    }
    private static func silverService() -> BHClubCourse {
        .init(id:"silverRail/silverService", title:"Silver service", metric:.perfect, goal:3, reward:24)
    }
    private static func compartmentGame() -> BHClubCourse {
        .init(id:"silverRail/compartmentGame", title:"Compartment game", metric:.trials, goal:3, reward:27)
    }
    private static func upperBerth() -> BHClubCourse {
        .init(id:"silverRail/upperBerth", title:"Upper berth", metric:.wins, goal:2, reward:30)
    }
    private static func lastStop() -> BHClubCourse {
        .init(id:"silverRail/lastStop", title:"Last stop", metric:.reputation, goal:165, reward:33)
    }

    static func atlasClub() -> Self {
        .init(id:"atlasClub", title:"Atlas Club", venue:"The map room",
              note:"Visiting chefs gather around the club atlas for a week of destination dinners.", finish:"Atlas contour",
              courses:[stampedTickets(), kitchenPassport(), trueNorth(), compassPoints(), mapRoomMaster(), borderCrossing()])
    }

    private static func stampedTickets() -> BHClubCourse {
        .init(id:"atlasClub/stampedTickets", title:"Stamped tickets", metric:.served, goal:8, reward:20)
    }
    private static func kitchenPassport() -> BHClubCourse {
        .init(id:"atlasClub/kitchenPassport", title:"Kitchen passport", metric:.shifts, goal:3, reward:23)
    }
    private static func trueNorth() -> BHClubCourse {
        .init(id:"atlasClub/trueNorth", title:"True north", metric:.perfect, goal:4, reward:26)
    }
    private static func compassPoints() -> BHClubCourse {
        .init(id:"atlasClub/compassPoints", title:"Compass points", metric:.trials, goal:3, reward:29)
    }
    private static func mapRoomMaster() -> BHClubCourse {
        .init(id:"atlasClub/mapRoomMaster", title:"Map room master", metric:.wins, goal:2, reward:32)
    }
    private static func borderCrossing() -> BHClubCourse {
        .init(id:"atlasClub/borderCrossing", title:"Border crossing", metric:.reputation, goal:175, reward:35)
    }

    static func rainCheck() -> Self {
        .init(id:"rainCheck", title:"Rain Check", venue:"The roof garden",
              note:"Rain glints off the glasshouse roof as late tables fill the open kitchen.", finish:"Rainwashed slate",
              courses:[gardenCovers(), weatherWindow(), glasshouseFinish(), rainyNightDraw(), clearSkies(), rooftopWhispers()])
    }

    private static func gardenCovers() -> BHClubCourse {
        .init(id:"rainCheck/gardenCovers", title:"Garden covers", metric:.served, goal:8, reward:22)
    }
    private static func weatherWindow() -> BHClubCourse {
        .init(id:"rainCheck/weatherWindow", title:"Weather window", metric:.shifts, goal:3, reward:25)
    }
    private static func glasshouseFinish() -> BHClubCourse {
        .init(id:"rainCheck/glasshouseFinish", title:"Glasshouse finish", metric:.perfect, goal:4, reward:28)
    }
    private static func rainyNightDraw() -> BHClubCourse {
        .init(id:"rainCheck/rainyNightDraw", title:"Rainy night draw", metric:.trials, goal:3, reward:31)
    }
    private static func clearSkies() -> BHClubCourse {
        .init(id:"rainCheck/clearSkies", title:"Clear skies", metric:.wins, goal:2, reward:34)
    }
    private static func rooftopWhispers() -> BHClubCourse {
        .init(id:"rainCheck/rooftopWhispers", title:"Rooftop whispers", metric:.reputation, goal:180, reward:37)
    }

    static func marbleHall() -> Self {
        .init(id:"marbleHall", title:"Marble Hall", venue:"The grand salon",
              note:"A tiled salon brings a formal brigade, exacting diners and a quiet card room.", finish:"Carrara frost",
              courses:[salonSeating(), whiteLinen(), marblePolish(), parlorRounds(), salonFavorite(), grandReception()])
    }

    private static func salonSeating() -> BHClubCourse {
        .init(id:"marbleHall/salonSeating", title:"Salon seating", metric:.served, goal:9, reward:24)
    }
    private static func whiteLinen() -> BHClubCourse {
        .init(id:"marbleHall/whiteLinen", title:"White linen", metric:.shifts, goal:4, reward:27)
    }
    private static func marblePolish() -> BHClubCourse {
        .init(id:"marbleHall/marblePolish", title:"Marble polish", metric:.perfect, goal:5, reward:30)
    }
    private static func parlorRounds() -> BHClubCourse {
        .init(id:"marbleHall/parlorRounds", title:"Parlor rounds", metric:.trials, goal:3, reward:33)
    }
    private static func salonFavorite() -> BHClubCourse {
        .init(id:"marbleHall/salonFavorite", title:"Salon favorite", metric:.wins, goal:2, reward:36)
    }
    private static func grandReception() -> BHClubCourse {
        .init(id:"marbleHall/grandReception", title:"Grand reception", metric:.reputation, goal:195, reward:39)
    }

    static func neonMarket() -> Self {
        .init(id:"neonMarket", title:"Neon Market", venue:"The night bazaar",
              note:"Take the house onto a humming market lane where the queue winds late into the night.", finish:"Electric weave",
              courses:[streetTickets(), marketNights(), hotOffTheGrate(), stallholderTable(), nightLaneAce(), streetReputation()])
    }

    private static func streetTickets() -> BHClubCourse {
        .init(id:"neonMarket/streetTickets", title:"Street tickets", metric:.served, goal:10, reward:26)
    }
    private static func marketNights() -> BHClubCourse {
        .init(id:"neonMarket/marketNights", title:"Market nights", metric:.shifts, goal:4, reward:29)
    }
    private static func hotOffTheGrate() -> BHClubCourse {
        .init(id:"neonMarket/hotOffTheGrate", title:"Hot off the grate", metric:.perfect, goal:5, reward:32)
    }
    private static func stallholderTable() -> BHClubCourse {
        .init(id:"neonMarket/stallholderTable", title:"Stallholder table", metric:.trials, goal:3, reward:35)
    }
    private static func nightLaneAce() -> BHClubCourse {
        .init(id:"neonMarket/nightLaneAce", title:"Night lane ace", metric:.wins, goal:3, reward:38)
    }
    private static func streetReputation() -> BHClubCourse {
        .init(id:"neonMarket/streetReputation", title:"Street reputation", metric:.reputation, goal:210, reward:41)
    }

    static func deepIndigo() -> Self {
        .init(id:"deepIndigo", title:"Deep Indigo", venue:"The listening bar",
              note:"A listening bar pairs unhurried cuts with the last record of the evening.", finish:"Indigo grooves",
              courses:[dinnerSet(), sideChanges(), perfectPitch(), backRoomSessions(), encoreHand(), housePressing()])
    }

    private static func dinnerSet() -> BHClubCourse {
        .init(id:"deepIndigo/dinnerSet", title:"Dinner set", metric:.served, goal:10, reward:28)
    }
    private static func sideChanges() -> BHClubCourse {
        .init(id:"deepIndigo/sideChanges", title:"Side changes", metric:.shifts, goal:4, reward:31)
    }
    private static func perfectPitch() -> BHClubCourse {
        .init(id:"deepIndigo/perfectPitch", title:"Perfect pitch", metric:.perfect, goal:5, reward:34)
    }
    private static func backRoomSessions() -> BHClubCourse {
        .init(id:"deepIndigo/backRoomSessions", title:"Back room sessions", metric:.trials, goal:4, reward:37)
    }
    private static func encoreHand() -> BHClubCourse {
        .init(id:"deepIndigo/encoreHand", title:"Encore hand", metric:.wins, goal:3, reward:40)
    }
    private static func housePressing() -> BHClubCourse {
        .init(id:"deepIndigo/housePressing", title:"House pressing", metric:.reputation, goal:220, reward:43)
    }

    static func glacierLine() -> Self {
        .init(id:"glacierLine", title:"Glacier Line", venue:"The alpine lodge",
              note:"High-altitude service meets a fireside table behind a wall of blue ice.", finish:"Alpine facets",
              courses:[lodgeTickets(), summitShifts(), glacierEdge(), firesideRounds(), highTable(), summitStamp()])
    }

    private static func lodgeTickets() -> BHClubCourse {
        .init(id:"glacierLine/lodgeTickets", title:"Lodge tickets", metric:.served, goal:11, reward:30)
    }
    private static func summitShifts() -> BHClubCourse {
        .init(id:"glacierLine/summitShifts", title:"Summit shifts", metric:.shifts, goal:4, reward:33)
    }
    private static func glacierEdge() -> BHClubCourse {
        .init(id:"glacierLine/glacierEdge", title:"Glacier edge", metric:.perfect, goal:6, reward:36)
    }
    private static func firesideRounds() -> BHClubCourse {
        .init(id:"glacierLine/firesideRounds", title:"Fireside rounds", metric:.trials, goal:4, reward:39)
    }
    private static func highTable() -> BHClubCourse {
        .init(id:"glacierLine/highTable", title:"High table", metric:.wins, goal:3, reward:42)
    }
    private static func summitStamp() -> BHClubCourse {
        .init(id:"glacierLine/summitStamp", title:"Summit stamp", metric:.reputation, goal:230, reward:45)
    }

    static func blueJubilee() -> Self {
        .init(id:"blueJubilee", title:"Blue Jubilee", venue:"The anniversary",
              note:"Bring the whole club back to the original dining room for its anniversary service.", finish:"Jubilee moiré",
              courses:[anniversaryCovers(), returnService(), signaturePlates(), reunionRounds(), jubileeChampion(), standingOvation()])
    }

    private static func anniversaryCovers() -> BHClubCourse {
        .init(id:"blueJubilee/anniversaryCovers", title:"Anniversary covers", metric:.served, goal:12, reward:32)
    }
    private static func returnService() -> BHClubCourse {
        .init(id:"blueJubilee/returnService", title:"Return service", metric:.shifts, goal:5, reward:35)
    }
    private static func signaturePlates() -> BHClubCourse {
        .init(id:"blueJubilee/signaturePlates", title:"Signature plates", metric:.perfect, goal:6, reward:38)
    }
    private static func reunionRounds() -> BHClubCourse {
        .init(id:"blueJubilee/reunionRounds", title:"Reunion rounds", metric:.trials, goal:4, reward:41)
    }
    private static func jubileeChampion() -> BHClubCourse {
        .init(id:"blueJubilee/jubileeChampion", title:"Jubilee champion", metric:.wins, goal:3, reward:44)
    }
    private static func standingOvation() -> BHClubCourse {
        .init(id:"blueJubilee/standingOvation", title:"Standing ovation", metric:.reputation, goal:255, reward:47)
    }

}
