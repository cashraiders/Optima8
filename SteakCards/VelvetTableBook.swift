import Foundation

enum VelvetTableBook {
    static let tables: [VelvetTable] = [
        theCornerBooth(), saltService(), gardenSociety(), theLateSeating(),
        coalRoom(), midnightMarket(), silverLining(), theSecondSitting(),
        doubleFeature(), tideChart(), coldGlass(), theLongCounter(),
        inkAndIron(), afterTheEncore(), oakGallery(), theListeningRoom(),
        nightCrossing(), blueNote(), chefExchange(), velvetSupper(),
        northWindow(), houseOfSalt(), steelAssembly(), theFourthSeason(),
        emberArchive(), theNightReview(), indigoSalon(), theLastInvitation()
    ]

    static func unlocked(wins: Int) -> [VelvetTable] {
        tables.filter { $0.wins <= wins }
    }

    static func nextTable(after wins: Int) -> VelvetTable? {
        tables.first { $0.wins > wins }
    }

    private static func theCornerBooth() -> VelvetTable {
        VelvetTable(id: "the-corner-booth", name: "The Corner Booth", guest: "A regular stops in for a familiar opening night supper.",
                    requests: [.ember, .brine, .grove, .steel], rule: .welcome, target: 24, purse: 22, wins: 0)
    }

    private static func saltService() -> VelvetTable {
        VelvetTable(id: "salt-service", name: "Salt Service", guest: "The sous-chef wants each course to follow the tasting notes.",
                    requests: [.brine, .steel, .grove, .brine], rule: .precision, target: 26, purse: 25, wins: 0)
    }

    private static func gardenSociety() -> VelvetTable {
        VelvetTable(id: "garden-society", name: "Garden Society", guest: "A florist orders a new arrangement for every course.",
                    requests: [.grove, .steel, .ember, .grove], rule: .variety, target: 28, purse: 28, wins: 1)
    }

    private static func theLateSeating() -> VelvetTable {
        VelvetTable(id: "the-late-seating", name: "The Late Seating", guest: "A night editor always remembers the last plate.",
                    requests: [.steel, .grove, .brine, .ember], rule: .finalCut, target: 28, purse: 29, wins: 1)
    }

    private static func coalRoom() -> VelvetTable {
        VelvetTable(id: "coal-room", name: "Coal Room", guest: "The pitmaster looks for a taste of the hearth in every bite.",
                    requests: [.ember, .grove, .brine, .steel, .ember], rule: .signature, target: 35, purse: 34, wins: 2)
    }

    private static func midnightMarket() -> VelvetTable {
        VelvetTable(id: "midnight-market", name: "Midnight Market", guest: "Four friends share a table after closing their stalls.",
                    requests: [.brine, .grove, .steel, .ember, .brine], rule: .critic, target: 36, purse: 36, wins: 2)
    }

    private static func silverLining() -> VelvetTable {
        VelvetTable(id: "silver-lining", name: "Silver Lining", guest: "A visiting silversmith asks for a clean, sharp opening.",
                    requests: [.steel, .steel, .grove, .brine, .ember], rule: .overture, target: 35, purse: 36, wins: 3)
    }

    private static func theSecondSitting() -> VelvetTable {
        VelvetTable(id: "the-second-sitting", name: "The Second Sitting", guest: "A stage manager arrives just before the curtain falls.",
                    requests: [.grove, .ember, .steel, .brine, .grove], rule: .afterHours, target: 36, purse: 37, wins: 3)
    }

    private static func doubleFeature() -> VelvetTable {
        VelvetTable(id: "double-feature", name: "Double Feature", guest: "Two film critics order their favorite plates in pairs.",
                    requests: [.ember, .ember, .brine, .steel, .steel], rule: .doubleDown, target: 35, purse: 38, wins: 4)
    }

    private static func tideChart() -> VelvetTable {
        VelvetTable(id: "tide-chart", name: "Tide Chart", guest: "A harbor pilot changes course when the tide turns.",
                    requests: [.brine, .steel, .grove, .brine, .ember], rule: .secondWind, target: 36, purse: 39, wins: 4)
    }

    private static func coldGlass() -> VelvetTable {
        VelvetTable(id: "cold-glass", name: "Cold Glass", guest: "A glassblower prizes a perfect line from first bite to last.",
                    requests: [.brine, .ember, .grove, .steel, .brine], rule: .precision, target: 38, purse: 40, wins: 5)
    }

    private static func theLongCounter() -> VelvetTable {
        VelvetTable(id: "the-long-counter", name: "The Long Counter", guest: "A traveling cook orders something new at every stop.",
                    requests: [.grove, .steel, .ember, .brine, .grove], rule: .variety, target: 38, purse: 42, wins: 5)
    }

    private static func inkAndIron() -> VelvetTable {
        VelvetTable(id: "ink-and-iron", name: "Ink and Iron", guest: "A letterpress artist asks each course to leave a mark.",
                    requests: [.steel, .ember, .grove, .ember, .steel], rule: .signature, target: 37, purse: 43, wins: 6)
    }

    private static func afterTheEncore() -> VelvetTable {
        VelvetTable(id: "after-the-encore", name: "After the Encore", guest: "The quartet arrives hungry after a second encore.",
                    requests: [.grove, .ember, .brine, .steel, .grove], rule: .afterHours, target: 38, purse: 44, wins: 6)
    }

    private static func oakGallery() -> VelvetTable {
        VelvetTable(id: "oak-gallery", name: "Oak Gallery", guest: "A gallery patron studies the menu like a private collection.",
                    requests: [.ember, .grove, .brine, .steel, .ember], rule: .critic, target: 40, purse: 45, wins: 7)
    }

    private static func theListeningRoom() -> VelvetTable {
        VelvetTable(id: "the-listening-room", name: "The Listening Room", guest: "A record collector loves a strong reprise.",
                    requests: [.brine, .brine, .grove, .steel, .steel], rule: .doubleDown, target: 37, purse: 46, wins: 7)
    }

    private static func nightCrossing() -> VelvetTable {
        VelvetTable(id: "night-crossing", name: "Night Crossing", guest: "The last ferry captain wants a memorable final plate.",
                    requests: [.grove, .steel, .ember, .brine, .ember], rule: .finalCut, target: 39, purse: 48, wins: 8)
    }

    private static func blueNote() -> VelvetTable {
        VelvetTable(id: "blue-note", name: "Blue Note", guest: "A pianist judges a menu by its first few notes.",
                    requests: [.steel, .brine, .grove, .ember, .steel], rule: .overture, target: 39, purse: 49, wins: 8)
    }

    private static func chefExchange() -> VelvetTable {
        VelvetTable(id: "chef-exchange", name: "Chef Exchange", guest: "A visiting head chef tests your instinct for a late change.",
                    requests: [.brine, .ember, .steel, .grove, .ember], rule: .secondWind, target: 38, purse: 50, wins: 9)
    }

    private static func velvetSupper() -> VelvetTable {
        VelvetTable(id: "velvet-supper", name: "Velvet Supper", guest: "The owner hosts a supper for the original kitchen crew.",
                    requests: [.ember, .steel, .brine, .grove, .ember], rule: .welcome, target: 40, purse: 51, wins: 9)
    }

    private static func northWindow() -> VelvetTable {
        VelvetTable(id: "north-window", name: "North Window", guest: "A photographer follows the light through five courses.",
                    requests: [.grove, .steel, .brine, .ember, .steel], rule: .variety, target: 42, purse: 53, wins: 10)
    }

    private static func houseOfSalt() -> VelvetTable {
        VelvetTable(id: "house-of-salt", name: "House of Salt", guest: "A salt merchant brings five carefully paired samples.",
                    requests: [.brine, .ember, .grove, .steel, .brine], rule: .signature, target: 40, purse: 54, wins: 11)
    }

    private static func steelAssembly() -> VelvetTable {
        VelvetTable(id: "steel-assembly", name: "Steel Assembly", guest: "A knife maker asks for a flawlessly matched tasting flight.",
                    requests: [.steel, .ember, .grove, .brine, .steel], rule: .precision, target: 44, purse: 56, wins: 12)
    }

    private static func theFourthSeason() -> VelvetTable {
        VelvetTable(id: "the-fourth-season", name: "The Fourth Season", guest: "A gardener celebrates each season in a single sitting.",
                    requests: [.grove, .brine, .steel, .grove, .ember], rule: .critic, target: 43, purse: 58, wins: 13)
    }

    private static func emberArchive() -> VelvetTable {
        VelvetTable(id: "ember-archive", name: "Ember Archive", guest: "A historian traces the line of fire through the menu.",
                    requests: [.ember, .ember, .steel, .steel, .brine], rule: .doubleDown, target: 41, purse: 59, wins: 14)
    }

    private static func theNightReview() -> VelvetTable {
        VelvetTable(id: "the-night-review", name: "The Night Review", guest: "The city critic waits quietly for your closing statement.",
                    requests: [.steel, .grove, .ember, .brine, .steel], rule: .finalCut, target: 43, purse: 62, wins: 15)
    }

    private static func indigoSalon() -> VelvetTable {
        VelvetTable(id: "indigo-salon", name: "Indigo Salon", guest: "A composer brings an unfinished score to dinner.",
                    requests: [.brine, .grove, .ember, .steel, .grove], rule: .afterHours, target: 43, purse: 63, wins: 16)
    }

    private static func theLastInvitation() -> VelvetTable {
        VelvetTable(id: "the-last-invitation", name: "The Last Invitation", guest: "The founding chef returns to the corner table.",
                    requests: [.steel, .ember, .brine, .grove, .steel, .ember], rule: .variety, target: 51, purse: 70, wins: 18)
    }
}
