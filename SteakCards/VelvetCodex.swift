import Foundation

enum VelvetCodex {
    static let deckSize = 8
    static let starterIDs = ["coal-kiss", "first-flame", "salt-flake", "cold-brine", "herb-press", "garden-tip", "edge-work", "silver-pass"]

    static let cards: [VelvetCard] = [
        coalKiss(), firstFlame(), slowBurn(), glowline(),
        torchSong(), emberCrown(), charMark(), ashVelvet(),
        blueFlame(), smokeRibbon(), lastCinder(), hearthBloom(),
        burnishedOak(), fireBell(), cinderCloche(), redIron(),
        nightKiln(), fireLedger(), bankedCoal(), crownOfAsh(),
        saltFlake(), coldBrine(), tidePool(), crystalRain(),
        saltedRim(), blueCurrent(), pearlSalt(), oceanGlass(),
        halfTide(), brineVeil(), moonSalt(), reefLine(),
        seaMirror(), silverShoal(), tidalDrift(), foamCrest(),
        soundingLine(), deepCurrent(), crystalCloche(), pearlHarvest(),
        herbPress(), gardenTip(), bayLeaf(), greenFlash(),
        juniperCrush(), parsleyCurl(), citrusTwist(), sageBloom(),
        cedarSmoke(), bitterLeaf(), wildSorrel(), mossSilk(),
        rosemaryStem(), thymeLedger(), fennelFrond(), botanicalInk(),
        winterHerb(), canopyCut(), gardenVault(), verdantCrown(),
        edgeWork(), silverPass(), benchKnife(), steelWaltz(),
        honedEdge(), counterBlade(), fineCut(), passToken(),
        carvingFork(), silverLine(), tastingSpoon(), knifeRoll(),
        diamondHone(), steelEtching(), blueSteel(), cutglass(),
        nightBell(), mirrorBlade(), serviceMedal(), silverCrown()
    ]

    private static let byID = Dictionary(uniqueKeysWithValues: cards.map { ($0.id, $0) })

    static func unlockedCards(wins: Int) -> [VelvetCard] {
        cards.filter { $0.wins <= wins }
    }

    static func card(_ id: String) -> VelvetCard? {
        byID[id]
    }

    static func deckIDs(_ saved: [String], wins: Int) -> [String] {
        var ids: [String] = []
        for id in saved + starterIDs {
            guard let card = card(id), card.wins <= wins, !ids.contains(id) else { continue }
            ids.append(id)
            if ids.count == deckSize { break }
        }
        return ids
    }

    static func deck(_ saved: [String], wins: Int) -> [VelvetCard] {
        deckIDs(saved, wins: wins).compactMap(card)
    }

    static func nextUnlock(after wins: Int) -> [VelvetCard] {
        guard let threshold = cards.lazy.map(\.wins).filter({ $0 > wins }).min() else { return [] }
        return cards.filter { $0.wins == threshold }
    }

    private static func coalKiss() -> VelvetCard {
        VelvetCard(id: "coal-kiss", name: "Coal Kiss", school: .ember, power: 4, ability: .match, strength: 2, wins: 0)
    }

    private static func firstFlame() -> VelvetCard {
        VelvetCard(id: "first-flame", name: "First Flame", school: .ember, power: 4, ability: .opener, strength: 3, wins: 0)
    }

    private static func slowBurn() -> VelvetCard {
        VelvetCard(id: "slow-burn", name: "Slow Burn", school: .ember, power: 4, ability: .closer, strength: 3, wins: 0)
    }

    private static func glowline() -> VelvetCard {
        VelvetCard(id: "glowline", name: "Glowline", school: .ember, power: 3, ability: .afterMatch, strength: 4, wins: 1)
    }

    private static func torchSong() -> VelvetCard {
        VelvetCard(id: "torch-song", name: "Torch Song", school: .ember, power: 4, ability: .contrast, strength: 3, wins: 2)
    }

    private static func emberCrown() -> VelvetCard {
        VelvetCard(id: "ember-crown", name: "Ember Crown", school: .ember, power: 4, ability: .procession, strength: 3, wins: 3)
    }

    private static func charMark() -> VelvetCard {
        VelvetCard(id: "char-mark", name: "Char Mark", school: .ember, power: 5, ability: .echo, strength: 2, wins: 4)
    }

    private static func ashVelvet() -> VelvetCard {
        VelvetCard(id: "ash-velvet", name: "Ash Velvet", school: .ember, power: 4, ability: .counterpoint, strength: 3, wins: 5)
    }

    private static func blueFlame() -> VelvetCard {
        VelvetCard(id: "blue-flame", name: "Blue Flame", school: .ember, power: 4, ability: .secondHalf, strength: 3, wins: 6)
    }

    private static func smokeRibbon() -> VelvetCard {
        VelvetCard(id: "smoke-ribbon", name: "Smoke Ribbon", school: .ember, power: 5, ability: .discovery, strength: 2, wins: 7)
    }

    private static func lastCinder() -> VelvetCard {
        VelvetCard(id: "last-cinder", name: "Last Cinder", school: .ember, power: 4, ability: .closer, strength: 5, wins: 8)
    }

    private static func hearthBloom() -> VelvetCard {
        VelvetCard(id: "hearth-bloom", name: "Hearth Bloom", school: .ember, power: 4, ability: .reserve, strength: 3, wins: 9)
    }

    private static func burnishedOak() -> VelvetCard {
        VelvetCard(id: "burnished-oak", name: "Burnished Oak", school: .ember, power: 5, ability: .firstHalf, strength: 3, wins: 10)
    }

    private static func fireBell() -> VelvetCard {
        VelvetCard(id: "fire-bell", name: "Fire Bell", school: .ember, power: 4, ability: .comeback, strength: 4, wins: 11)
    }

    private static func cinderCloche() -> VelvetCard {
        VelvetCard(id: "cinder-cloche", name: "Cinder Cloche", school: .ember, power: 4, ability: .cleanSlate, strength: 4, wins: 12)
    }

    private static func redIron() -> VelvetCard {
        VelvetCard(id: "red-iron", name: "Red Iron", school: .ember, power: 5, ability: .encore, strength: 3, wins: 13)
    }

    private static func nightKiln() -> VelvetCard {
        VelvetCard(id: "night-kiln", name: "Night Kiln", school: .ember, power: 5, ability: .middle, strength: 3, wins: 14)
    }

    private static func fireLedger() -> VelvetCard {
        VelvetCard(id: "fire-ledger", name: "Fire Ledger", school: .ember, power: 5, ability: .match, strength: 4, wins: 16)
    }

    private static func bankedCoal() -> VelvetCard {
        VelvetCard(id: "banked-coal", name: "Banked Coal", school: .ember, power: 5, ability: .echo, strength: 4, wins: 18)
    }

    private static func crownOfAsh() -> VelvetCard {
        VelvetCard(id: "crown-of-ash", name: "Crown of Ash", school: .ember, power: 5, ability: .closer, strength: 6, wins: 20)
    }

    private static func saltFlake() -> VelvetCard {
        VelvetCard(id: "salt-flake", name: "Salt Flake", school: .brine, power: 4, ability: .discovery, strength: 2, wins: 0)
    }

    private static func coldBrine() -> VelvetCard {
        VelvetCard(id: "cold-brine", name: "Cold Brine", school: .brine, power: 4, ability: .reserve, strength: 2, wins: 0)
    }

    private static func tidePool() -> VelvetCard {
        VelvetCard(id: "tide-pool", name: "Tide Pool", school: .brine, power: 4, ability: .echo, strength: 3, wins: 0)
    }

    private static func crystalRain() -> VelvetCard {
        VelvetCard(id: "crystal-rain", name: "Crystal Rain", school: .brine, power: 4, ability: .opener, strength: 3, wins: 1)
    }

    private static func saltedRim() -> VelvetCard {
        VelvetCard(id: "salted-rim", name: "Salted Rim", school: .brine, power: 4, ability: .match, strength: 3, wins: 2)
    }

    private static func blueCurrent() -> VelvetCard {
        VelvetCard(id: "blue-current", name: "Blue Current", school: .brine, power: 4, ability: .afterMatch, strength: 3, wins: 3)
    }

    private static func pearlSalt() -> VelvetCard {
        VelvetCard(id: "pearl-salt", name: "Pearl Salt", school: .brine, power: 4, ability: .firstHalf, strength: 3, wins: 4)
    }

    private static func oceanGlass() -> VelvetCard {
        VelvetCard(id: "ocean-glass", name: "Ocean Glass", school: .brine, power: 4, ability: .middle, strength: 3, wins: 5)
    }

    private static func halfTide() -> VelvetCard {
        VelvetCard(id: "half-tide", name: "Half Tide", school: .brine, power: 4, ability: .comeback, strength: 4, wins: 6)
    }

    private static func brineVeil() -> VelvetCard {
        VelvetCard(id: "brine-veil", name: "Brine Veil", school: .brine, power: 5, ability: .contrast, strength: 2, wins: 7)
    }

    private static func moonSalt() -> VelvetCard {
        VelvetCard(id: "moon-salt", name: "Moon Salt", school: .brine, power: 4, ability: .secondHalf, strength: 4, wins: 8)
    }

    private static func reefLine() -> VelvetCard {
        VelvetCard(id: "reef-line", name: "Reef Line", school: .brine, power: 5, ability: .reserve, strength: 2, wins: 9)
    }

    private static func seaMirror() -> VelvetCard {
        VelvetCard(id: "sea-mirror", name: "Sea Mirror", school: .brine, power: 5, ability: .echo, strength: 3, wins: 10)
    }

    private static func silverShoal() -> VelvetCard {
        VelvetCard(id: "silver-shoal", name: "Silver Shoal", school: .brine, power: 4, ability: .procession, strength: 4, wins: 11)
    }

    private static func tidalDrift() -> VelvetCard {
        VelvetCard(id: "tidal-drift", name: "Tidal Drift", school: .brine, power: 4, ability: .cleanSlate, strength: 4, wins: 12)
    }

    private static func foamCrest() -> VelvetCard {
        VelvetCard(id: "foam-crest", name: "Foam Crest", school: .brine, power: 5, ability: .opener, strength: 4, wins: 13)
    }

    private static func soundingLine() -> VelvetCard {
        VelvetCard(id: "sounding-line", name: "Sounding Line", school: .brine, power: 5, ability: .encore, strength: 3, wins: 14)
    }

    private static func deepCurrent() -> VelvetCard {
        VelvetCard(id: "deep-current", name: "Deep Current", school: .brine, power: 5, ability: .discovery, strength: 4, wins: 16)
    }

    private static func crystalCloche() -> VelvetCard {
        VelvetCard(id: "crystal-cloche", name: "Crystal Cloche", school: .brine, power: 5, ability: .match, strength: 4, wins: 18)
    }

    private static func pearlHarvest() -> VelvetCard {
        VelvetCard(id: "pearl-harvest", name: "Pearl Harvest", school: .brine, power: 5, ability: .counterpoint, strength: 4, wins: 20)
    }

    private static func herbPress() -> VelvetCard {
        VelvetCard(id: "herb-press", name: "Herb Press", school: .grove, power: 4, ability: .contrast, strength: 2, wins: 0)
    }

    private static func gardenTip() -> VelvetCard {
        VelvetCard(id: "garden-tip", name: "Garden Tip", school: .grove, power: 4, ability: .firstHalf, strength: 2, wins: 0)
    }

    private static func bayLeaf() -> VelvetCard {
        VelvetCard(id: "bay-leaf", name: "Bay Leaf", school: .grove, power: 4, ability: .encore, strength: 3, wins: 0)
    }

    private static func greenFlash() -> VelvetCard {
        VelvetCard(id: "green-flash", name: "Green Flash", school: .grove, power: 4, ability: .discovery, strength: 3, wins: 1)
    }

    private static func juniperCrush() -> VelvetCard {
        VelvetCard(id: "juniper-crush", name: "Juniper Crush", school: .grove, power: 4, ability: .match, strength: 3, wins: 2)
    }

    private static func parsleyCurl() -> VelvetCard {
        VelvetCard(id: "parsley-curl", name: "Parsley Curl", school: .grove, power: 4, ability: .echo, strength: 3, wins: 3)
    }

    private static func citrusTwist() -> VelvetCard {
        VelvetCard(id: "citrus-twist", name: "Citrus Twist", school: .grove, power: 4, ability: .secondHalf, strength: 3, wins: 4)
    }

    private static func sageBloom() -> VelvetCard {
        VelvetCard(id: "sage-bloom", name: "Sage Bloom", school: .grove, power: 4, ability: .afterMatch, strength: 3, wins: 5)
    }

    private static func cedarSmoke() -> VelvetCard {
        VelvetCard(id: "cedar-smoke", name: "Cedar Smoke", school: .grove, power: 4, ability: .reserve, strength: 3, wins: 6)
    }

    private static func bitterLeaf() -> VelvetCard {
        VelvetCard(id: "bitter-leaf", name: "Bitter Leaf", school: .grove, power: 5, ability: .counterpoint, strength: 2, wins: 7)
    }

    private static func wildSorrel() -> VelvetCard {
        VelvetCard(id: "wild-sorrel", name: "Wild Sorrel", school: .grove, power: 4, ability: .cleanSlate, strength: 4, wins: 8)
    }

    private static func mossSilk() -> VelvetCard {
        VelvetCard(id: "moss-silk", name: "Moss Silk", school: .grove, power: 5, ability: .middle, strength: 2, wins: 9)
    }

    private static func rosemaryStem() -> VelvetCard {
        VelvetCard(id: "rosemary-stem", name: "Rosemary Stem", school: .grove, power: 5, ability: .opener, strength: 4, wins: 10)
    }

    private static func thymeLedger() -> VelvetCard {
        VelvetCard(id: "thyme-ledger", name: "Thyme Ledger", school: .grove, power: 4, ability: .procession, strength: 4, wins: 11)
    }

    private static func fennelFrond() -> VelvetCard {
        VelvetCard(id: "fennel-frond", name: "Fennel Frond", school: .grove, power: 5, ability: .comeback, strength: 3, wins: 12)
    }

    private static func botanicalInk() -> VelvetCard {
        VelvetCard(id: "botanical-ink", name: "Botanical Ink", school: .grove, power: 5, ability: .firstHalf, strength: 3, wins: 13)
    }

    private static func winterHerb() -> VelvetCard {
        VelvetCard(id: "winter-herb", name: "Winter Herb", school: .grove, power: 5, ability: .closer, strength: 4, wins: 14)
    }

    private static func canopyCut() -> VelvetCard {
        VelvetCard(id: "canopy-cut", name: "Canopy Cut", school: .grove, power: 5, ability: .discovery, strength: 4, wins: 16)
    }

    private static func gardenVault() -> VelvetCard {
        VelvetCard(id: "garden-vault", name: "Garden Vault", school: .grove, power: 5, ability: .reserve, strength: 3, wins: 18)
    }

    private static func verdantCrown() -> VelvetCard {
        VelvetCard(id: "verdant-crown", name: "Verdant Crown", school: .grove, power: 5, ability: .contrast, strength: 4, wins: 20)
    }

    private static func edgeWork() -> VelvetCard {
        VelvetCard(id: "edge-work", name: "Edge Work", school: .steel, power: 4, ability: .middle, strength: 2, wins: 0)
    }

    private static func silverPass() -> VelvetCard {
        VelvetCard(id: "silver-pass", name: "Silver Pass", school: .steel, power: 4, ability: .counterpoint, strength: 2, wins: 0)
    }

    private static func benchKnife() -> VelvetCard {
        VelvetCard(id: "bench-knife", name: "Bench Knife", school: .steel, power: 4, ability: .afterMatch, strength: 3, wins: 0)
    }

    private static func steelWaltz() -> VelvetCard {
        VelvetCard(id: "steel-waltz", name: "Steel Waltz", school: .steel, power: 4, ability: .contrast, strength: 3, wins: 1)
    }

    private static func honedEdge() -> VelvetCard {
        VelvetCard(id: "honed-edge", name: "Honed Edge", school: .steel, power: 4, ability: .match, strength: 3, wins: 2)
    }

    private static func counterBlade() -> VelvetCard {
        VelvetCard(id: "counter-blade", name: "Counter Blade", school: .steel, power: 4, ability: .comeback, strength: 3, wins: 3)
    }

    private static func fineCut() -> VelvetCard {
        VelvetCard(id: "fine-cut", name: "Fine Cut", school: .steel, power: 5, ability: .opener, strength: 2, wins: 4)
    }

    private static func passToken() -> VelvetCard {
        VelvetCard(id: "pass-token", name: "Pass Token", school: .steel, power: 4, ability: .reserve, strength: 3, wins: 5)
    }

    private static func carvingFork() -> VelvetCard {
        VelvetCard(id: "carving-fork", name: "Carving Fork", school: .steel, power: 4, ability: .echo, strength: 4, wins: 6)
    }

    private static func silverLine() -> VelvetCard {
        VelvetCard(id: "silver-line", name: "Silver Line", school: .steel, power: 5, ability: .encore, strength: 2, wins: 7)
    }

    private static func tastingSpoon() -> VelvetCard {
        VelvetCard(id: "tasting-spoon", name: "Tasting Spoon", school: .steel, power: 4, ability: .discovery, strength: 4, wins: 8)
    }

    private static func knifeRoll() -> VelvetCard {
        VelvetCard(id: "knife-roll", name: "Knife Roll", school: .steel, power: 5, ability: .secondHalf, strength: 2, wins: 9)
    }

    private static func diamondHone() -> VelvetCard {
        VelvetCard(id: "diamond-hone", name: "Diamond Hone", school: .steel, power: 5, ability: .firstHalf, strength: 3, wins: 10)
    }

    private static func steelEtching() -> VelvetCard {
        VelvetCard(id: "steel-etching", name: "Steel Etching", school: .steel, power: 5, ability: .procession, strength: 3, wins: 11)
    }

    private static func blueSteel() -> VelvetCard {
        VelvetCard(id: "blue-steel", name: "Blue Steel", school: .steel, power: 4, ability: .cleanSlate, strength: 4, wins: 12)
    }

    private static func cutglass() -> VelvetCard {
        VelvetCard(id: "cutglass", name: "Cutglass", school: .steel, power: 5, ability: .closer, strength: 4, wins: 13)
    }

    private static func nightBell() -> VelvetCard {
        VelvetCard(id: "night-bell", name: "Night Bell", school: .steel, power: 5, ability: .afterMatch, strength: 3, wins: 14)
    }

    private static func mirrorBlade() -> VelvetCard {
        VelvetCard(id: "mirror-blade", name: "Mirror Blade", school: .steel, power: 5, ability: .counterpoint, strength: 3, wins: 16)
    }

    private static func serviceMedal() -> VelvetCard {
        VelvetCard(id: "service-medal", name: "Service Medal", school: .steel, power: 5, ability: .match, strength: 4, wins: 18)
    }

    private static func silverCrown() -> VelvetCard {
        VelvetCard(id: "silver-crown", name: "Silver Crown", school: .steel, power: 5, ability: .middle, strength: 4, wins: 20)
    }
}
