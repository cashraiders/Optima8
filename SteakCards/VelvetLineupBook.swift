import Foundation

struct VelvetLineup: Identifiable {
    let name: String
    let note: String
    let ids: [String]
    var id: String { name }
    var threshold: Int { ids.compactMap(VelvetCodex.card).map(\.wins).max() ?? 0 }

    func available(after wins: Int) -> Bool { threshold <= wins }
}

enum VelvetLineupBook {
    static let presets: [VelvetLineup] = [
        serviceEight(), lastCall(), openingAct(), pairingFlight(),
        counterService(), repeatOrder(), miseEnPlace(), theLateEdit(),
        doubleHeat(), firstSitting(), changingHands(), gardenFlight(),
        seaGlass(), passBrigade(), discoveryMenu(), lastCourse()
    ]

    private static func serviceEight() -> VelvetLineup {
        VelvetLineup(name: "Service Eight", note: "A balanced house deck with two cards in each suit.",
                     ids: ["coal-kiss", "first-flame", "salt-flake", "cold-brine", "herb-press", "garden-tip", "edge-work", "silver-pass"])
    }

    private static func lastCall() -> VelvetLineup {
        VelvetLineup(name: "Last Call", note: "Save Slow Burn for the final course and keep a late match ready.",
                     ids: ["coal-kiss", "slow-burn", "cold-brine", "tide-pool", "herb-press", "bay-leaf", "edge-work", "bench-knife"])
    }

    private static func openingAct() -> VelvetLineup {
        VelvetLineup(name: "Opening Act", note: "Lead with First Flame or Crystal Rain, then switch suits.",
                     ids: ["first-flame", "glowline", "crystal-rain", "salt-flake", "green-flash", "garden-tip", "steel-waltz", "edge-work"])
    }

    private static func pairingFlight() -> VelvetLineup {
        VelvetLineup(name: "Pairing Flight", note: "Keep each suit available for the guest’s next request.",
                     ids: ["coal-kiss", "torch-song", "salted-rim", "cold-brine", "juniper-crush", "herb-press", "honed-edge", "silver-pass"])
    }

    private static func counterService() -> VelvetLineup {
        VelvetLineup(name: "Counter Service", note: "Use the opening bonuses and recover when you fall behind pace.",
                     ids: ["first-flame", "ember-crown", "crystal-rain", "pearl-salt", "green-flash", "bay-leaf", "counter-blade", "bench-knife"])
    }

    private static func repeatOrder() -> VelvetLineup {
        VelvetLineup(name: "Repeat Order", note: "Repeat Ember or Brine for extra points and finish with Slow Burn.",
                     ids: ["char-mark", "first-flame", "slow-burn", "tide-pool", "ocean-glass", "parsley-curl", "herb-press", "edge-work"])
    }

    private static func miseEnPlace() -> VelvetLineup {
        VelvetLineup(name: "Mise en Place", note: "Hold the redraw to keep reserve bonuses live.",
                     ids: ["coal-kiss", "slow-burn", "cold-brine", "salt-flake", "cedar-smoke", "green-flash", "pass-token", "counter-blade"])
    }

    private static func theLateEdit() -> VelvetLineup {
        VelvetLineup(name: "The Late Edit", note: "Keep your best closing cards in hand for the last two courses.",
                     ids: ["slow-burn", "blue-flame", "half-tide", "moon-salt", "citrus-twist", "bay-leaf", "silver-line", "edge-work"])
    }

    private static func doubleHeat() -> VelvetLineup {
        VelvetLineup(name: "Double Heat", note: "Lean on repeat Ember plays with two off-suit options.",
                     ids: ["coal-kiss", "first-flame", "slow-burn", "char-mark", "blue-flame", "last-cinder", "salt-flake", "silver-pass"])
    }

    private static func firstSitting() -> VelvetLineup {
        VelvetLineup(name: "First Sitting", note: "Build a lead from cards that reward the first two courses.",
                     ids: ["first-flame", "burnished-oak", "pearl-salt", "crystal-rain", "rosemary-stem", "garden-tip", "fine-cut", "diamond-hone"])
    }

    private static func changingHands() -> VelvetLineup {
        VelvetLineup(name: "Changing Hands", note: "Use your redraw early to switch on late-deck abilities.",
                     ids: ["cinder-cloche", "torch-song", "tidal-drift", "blue-current", "wild-sorrel", "bitter-leaf", "blue-steel", "steel-waltz"])
    }

    private static func gardenFlight() -> VelvetLineup {
        VelvetLineup(name: "Garden Flight", note: "Switch through the garden suits and close with Ember.",
                     ids: ["slow-burn", "salt-flake", "herb-press", "green-flash", "rosemary-stem", "sage-bloom", "citrus-twist", "silver-line"])
    }

    private static func seaGlass() -> VelvetLineup {
        VelvetLineup(name: "Sea Glass", note: "A Brine-heavy flight for repeat and signature tables.",
                     ids: ["coal-kiss", "cold-brine", "tide-pool", "salted-rim", "sea-mirror", "moon-salt", "salt-flake", "edge-work"])
    }

    private static func passBrigade() -> VelvetLineup {
        VelvetLineup(name: "Pass Brigade", note: "Build around Steel, changing pace as the hand unfolds.",
                     ids: ["first-flame", "cold-brine", "herb-press", "edge-work", "honed-edge", "steel-waltz", "counter-blade", "pass-token"])
    }

    private static func discoveryMenu() -> VelvetLineup {
        VelvetLineup(name: "Discovery Menu", note: "Save unplayed suits for their first appearance and a closing match.",
                     ids: ["smoke-ribbon", "fire-ledger", "salt-flake", "deep-current", "green-flash", "canopy-cut", "tasting-spoon", "service-medal"])
    }

    private static func lastCourse() -> VelvetLineup {
        VelvetLineup(name: "Last Course", note: "Play a clean middle and hold a powerful final card.",
                     ids: ["crown-of-ash", "slow-burn", "deep-current", "blue-current", "winter-herb", "canopy-cut", "carving-fork", "silver-crown"])
    }
}

struct VelvetSavedList: Identifiable, Codable, Equatable {
    let id: UUID
    let name: String
    let ids: [String]

    func available(after wins: Int) -> Bool {
        ids.count == VelvetCodex.deckSize && Set(ids).count == ids.count &&
            ids.allSatisfy { id in VelvetCodex.card(id).map { $0.wins <= wins } == true }
    }
}

enum VelvetArchives {
    static func decode(_ data: Data) -> [VelvetSavedList] {
        (try? JSONDecoder().decode([VelvetSavedList].self, from: data)) ?? []
    }

    static func encode(_ lists: [VelvetSavedList]) -> Data? {
        try? JSONEncoder().encode(lists)
    }

    static func normalName(_ input: String) -> String {
        String(input.trimmingCharacters(in: .whitespacesAndNewlines).prefix(40))
    }

    static func canSave(name: String, among lists: [VelvetSavedList]) -> Bool {
        let compact = normalName(name)
        return !compact.isEmpty && !lists.contains { $0.name.caseInsensitiveCompare(compact) == .orderedSame }
    }
}
