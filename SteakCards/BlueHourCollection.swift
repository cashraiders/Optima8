import SwiftUI

private enum BHCollectionShelf: String, CaseIterable {
    case recipes = "Recipes"
    case pantry = "Ingredients"

    var entries: [BHCollectionCard] {
        switch self {
        case .recipes: BHCollectionCard.plates
        case .pantry: BHCollectionCard.pantry
        }
    }

    var symbol: String {
        switch self {
        case .recipes: "book.closed"
        case .pantry: "leaf"
        }
    }
}

private enum BHCollectionAvailability: String, CaseIterable {
    case all = "All entries"
    case available = "Unlocked"
    case locked = "Locked"

    func shows(_ unlocked: Bool) -> Bool {
        switch self {
        case .all: true
        case .available: unlocked
        case .locked: !unlocked
        }
    }
}

private enum BHCollectionCard: Identifiable, Hashable {
    case recipe(CinderKitchenRecipe)
    case ingredient(CinderKitchenIngredient)

    static let plates = CinderKitchenLibrary.recipes.map(Self.recipe)
    static let pantry = CinderKitchenLibrary.ingredients.map(Self.ingredient)
    static let plateIndex = Dictionary(uniqueKeysWithValues: plates.enumerated().map { ($1.id, $0 + 1) })
    static let pantryIndex = Dictionary(uniqueKeysWithValues: pantry.enumerated().map { ($1.id, $0 + 1) })
    static let pairs = Dictionary(grouping: CinderKitchenLibrary.recipes, by: \.ingredientID)

    var id: String {
        switch self {
        case .recipe(let row): "plate/" + row.id
        case .ingredient(let row): "pantry/" + row.id
        }
    }

    var title: String {
        switch self {
        case .recipe(let row): row.name
        case .ingredient(let row): row.name
        }
    }

    var subtitle: String {
        switch self {
        case .recipe(let row): row.cut + " · " + row.region
        case .ingredient(let row): row.family + " · " + String(Self.pairs[row.id]?.count ?? 0) + " pairings"
        }
    }

    var note: String {
        switch self {
        case .recipe(let row): row.note
        case .ingredient(let row): row.note
        }
    }

    var category: String {
        switch self {
        case .recipe(let row): row.region
        case .ingredient(let row): row.family
        }
    }

    var requiredRank: Int {
        switch self {
        case .recipe(let row): row.requiredRank
        case .ingredient(let row): row.requiredRank
        }
    }

    var requiredWins: Int {
        switch self {
        case .recipe(let row): row.requiredWins
        case .ingredient(let row): row.requiredWins
        }
    }

    var catalogNumber: String {
        let n: Int
        switch self {
        case .recipe: n = Self.plateIndex[id] ?? 0
        case .ingredient: n = Self.pantryIndex[id] ?? 0
        }
        return String(format: "%03d", n)
    }

    var symbol: String {
        switch self {
        case .recipe(let row):
            if row.isSpecial { return "sparkles" }
            switch row.region {
            case "House Classics": return "flame"
            case "Bistro Night": return "wineglass"
            case "Ember Coast": return "sun.horizon"
            case "Northern Smoke": return "mountain.2"
            case "Pacific Counter": return "water.waves"
            case "Olive Terrace": return "leaf"
            case "Desert Supper": return "sun.max"
            default: return "moon.stars"
            }
        case .ingredient(let row):
            switch row.family {
            case "Herb": return "leaf"
            case "Butter", "Paste": return "square.stack"
            case "Glaze", "Sauce", "Oil": return "drop"
            case "Citrus", "Fruit": return "circle.lefthalf.filled"
            case "Salt", "Spice", "Seed": return "circle.hexagongrid"
            case "Pickle": return "water.waves"
            default: return "sparkles"
            }
        }
    }

    var pairings: [Self] {
        switch self {
        case .recipe(let row):
            return CinderKitchenLibrary.ingredient(row.ingredientID).map { [.ingredient($0)] } ?? []
        case .ingredient(let row):
            return (Self.pairs[row.id] ?? []).map(Self.recipe)
        }
    }

    func unlocked(in book: CinderHouseBook) -> Bool {
        book.rank >= requiredRank && book.trialWins >= requiredWins
    }

    func containsSearch(_ term: String) -> Bool {
        if term.isEmpty { return true }
        return title.localizedCaseInsensitiveContains(term) || subtitle.localizedCaseInsensitiveContains(term)
    }
}

struct BHCollectionBoard: View {
    @EnvironmentObject private var store: CinderHouseStore
    @State private var shelf: BHCollectionShelf = .recipes
    @State private var access: BHCollectionAvailability = .all
    @State private var chapter = ""
    @State private var query = ""
    @State private var selected: BHCollectionCard?
    @FocusState private var searching: Bool

    var body: some View {
        let rows = matchingEntries()
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                heading()
                if query.isEmpty && access == .all && chapter.isEmpty {
                    if let featured = passPick() { featuredCard(featured) }
                }
                shelfSelector()
                finder()
                HStack {
                    BHKicker(title: chapter.isEmpty ? access.rawValue : chapter)
                    Spacer()
                    Text("\(rows.count) \(rows.count == 1 ? "ENTRY" : "ENTRIES")")
                        .font(BHType.mono(10)).foregroundStyle(BHInk.muted)
                }.padding(.top, 15).padding(.bottom, 8)
                if rows.isEmpty {
                    emptySearch()
                } else {
                    ForEach(rows) { item in
                        Button { open(item) } label: {
                            BHCollectionLine(item: item, unlocked: item.unlocked(in: store.book))
                        }.buttonStyle(BHPress())
                        BHRule()
                    }
                }
            }.padding(.horizontal, 20).padding(.bottom, 24)
        }
        .scrollDismissesKeyboard(.interactively).scrollIndicators(.hidden)
        .sheet(item: $selected) { card in
            BHCollectionDetail(root: card).environmentObject(store)
                .environment(\.locale, Locale(identifier: "en_US")).preferredColorScheme(.dark)
        }
    }

    private func heading() -> some View {
        let openCount = shelf.entries.filter { $0.unlocked(in: store.book) }.count
        return VStack(alignment: .leading, spacing: 4) {
            HStack {
                HStack(spacing: 7) {
                    Rectangle().fill(BHInk.ice).frame(width: 14, height: 2)
                    BHKicker(title: "House archive", tint: BHInk.ice)
                }
                Spacer()
                Text("\(openCount) / \(shelf.entries.count) OPEN")
                    .font(BHType.mono(10)).foregroundStyle(BHInk.muted)
            }
            Text("Collection").font(BHType.display(48)).tracking(-1.3)
        }.padding(.top, 21).padding(.bottom, 16)
    }

    private func passPick() -> BHCollectionCard? {
        let number = store.book.shiftCount + 1
        let shift = CinderKitchenArchive.current(
            number: number, rank: store.book.rank, wins: store.book.trialWins, chefLevel: store.book.chefLevel
        )
        return shelf == .recipes ? .recipe(shift.ticket.recipe) : .ingredient(shift.ticket.finish)
    }

    private func featuredCard(_ item: BHCollectionCard) -> some View {
        Button {
            open(item)
        } label: {
            HStack(alignment: .bottom, spacing: 10) {
                VStack(alignment: .leading, spacing: 6) {
                    BHKicker(title: shelf == .recipes ? "At the pass" : "On the ticket", tint: BHInk.ice)
                    Text(item.title).font(BHType.display(30)).lineLimit(2)
                    Text(shelf == .recipes ? item.category : item.category + " / Finishing pantry")
                        .font(BHType.body(14)).foregroundStyle(BHInk.white.opacity(0.82))
                }
                Spacer(minLength: 4)
                Image(systemName: "arrow.up.right").font(.system(size: 16, weight: .semibold))
                    .frame(width: 32, height: 32).background(BHInk.base.opacity(0.72))
            }.padding(14).frame(maxWidth: .infinity, minHeight: 108, alignment: .leading)
                .background {
                    GeometryReader { geo in
                        ZStack {
                            Image("bh-steak").resizable().scaledToFill()
                                .frame(width: geo.size.width, height: geo.size.height).clipped()
                            LinearGradient(colors: [.black.opacity(0.90), .black.opacity(0.42), .clear], startPoint: .leading, endPoint: .trailing)
                        }
                    }
                }
                .foregroundStyle(BHInk.white).clipShape(BHBevel(cut: 7))
        }.buttonStyle(BHPress()).padding(.bottom, 15)
    }

    private func shelfSelector() -> some View {
        HStack(spacing: 3) {
            ForEach(BHCollectionShelf.allCases, id: \.self) { tab in
                let on = shelf == tab
                Button {
                    if !on { setShelf(tab) }
                } label: {
                    HStack(spacing: 7) {
                        Image(systemName: tab.symbol).font(.system(size: 13, weight: .semibold))
                        Text(tab.rawValue).font(BHType.strong(16))
                    }.foregroundStyle(on ? BHInk.black : BHInk.muted)
                        .frame(maxWidth: .infinity, minHeight: 41).background(on ? BHInk.ice : .clear)
                }.buttonStyle(BHPress()).accessibilityAddTraits(on ? .isSelected : [])
            }
        }.padding(3).background(BHInk.panel)
            .overlay(Rectangle().strokeBorder(BHInk.line)).padding(.bottom, 9)
    }

    private func setShelf(_ tab: BHCollectionShelf) {
        shelf = tab
        chapter = ""
        store.feedback()
    }

    private func finder() -> some View {
        HStack(spacing: 7) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass").font(.system(size: 15)).foregroundStyle(BHInk.muted)
                TextField(shelf == .recipes ? "Find a recipe or a cut" : "Find an ingredient", text: $query)
                    .focused($searching).autocorrectionDisabled().textInputAutocapitalization(.never)
                    .font(BHType.body(15)).foregroundStyle(BHInk.white).submitLabel(.done)
                    .onSubmit { searching = false }
                if !query.isEmpty {
                    Button { query = "" } label: {
                        Image(systemName: "xmark.circle.fill").foregroundStyle(BHInk.muted)
                            .frame(width: 32, height: 42)
                    }.buttonStyle(.plain).accessibilityLabel("Clear search")
                }
            }.padding(.leading, 12).padding(.trailing, 4)
                .frame(minHeight: 44).background(BHInk.panel)
                .overlay(Rectangle().strokeBorder(BHInk.line))
            Menu {
                Picker("Availability", selection: $access) {
                    ForEach(BHCollectionAvailability.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                }
                Menu(shelf == .recipes ? "Culinary chapter" : "Ingredient family") {
                    Picker("Category", selection: $chapter) {
                        Text("All categories").tag("")
                        ForEach(categories(), id: \.self) { Text($0).tag($0) }
                    }
                }
                if access != .all || !chapter.isEmpty {
                    Button("Reset filters") { clearFilters() }
                }
            } label: {
                Image(systemName: "line.3.horizontal.decrease")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(access == .all && chapter.isEmpty ? BHInk.ice : BHInk.black)
                    .frame(width: 45, height: 44)
                    .background(access == .all && chapter.isEmpty ? BHInk.raised : BHInk.ice)
            }.accessibilityLabel("Filter collection").accessibilityValue(access.rawValue + (chapter.isEmpty ? "" : ", " + chapter))
        }
    }

    private func categories() -> [String] {
        Array(Set(shelf.entries.map(\.category))).sorted()
    }

    private func matchingEntries() -> [BHCollectionCard] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let matching = shelf.entries.filter {
            $0.containsSearch(term) && (chapter.isEmpty || $0.category == chapter) && access.shows($0.unlocked(in: store.book))
        }
        guard access == .all else { return matching }
        return matching.filter { $0.unlocked(in: store.book) } + matching.filter { !$0.unlocked(in: store.book) }
    }

    private func emptySearch() -> some View {
        VStack(spacing: 8) {
            Image(systemName: "magnifyingglass").font(.system(size: 25)).foregroundStyle(BHInk.ice)
            Text("No matching entries").font(BHType.display(25))
            Button("Clear search and filters") {
                clearFilters()
                query = ""
                searching = false
            }.font(BHType.strong(15)).foregroundStyle(BHInk.ice).frame(minHeight: 42)
        }.padding(.vertical, 23).frame(maxWidth: .infinity)
    }

    private func clearFilters() {
        access = .all
        chapter = ""
    }

    private func open(_ item: BHCollectionCard) {
        searching = false
        store.feedback()
        selected = item
    }
}

private struct BHCollectionLine: View {
    let item: BHCollectionCard
    let unlocked: Bool

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Rectangle().fill(unlocked ? BHInk.raised : BHInk.panel)
                Image(systemName: item.symbol).font(.system(size: 19, weight: .regular))
                    .foregroundStyle(unlocked ? BHInk.ice : BHInk.muted)
            }.frame(width: 39, height: 43)
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title).font(BHType.strong(17)).foregroundStyle(BHInk.white)
                Text(item.subtitle).font(BHType.body(14)).foregroundStyle(BHInk.muted)
            }
            Spacer(minLength: 3)
            if !unlocked {
                Image(systemName: "lock").font(.system(size: 12)).foregroundStyle(BHInk.muted)
            }
            Image(systemName: "chevron.right").font(.system(size: 10, weight: .bold)).foregroundStyle(BHInk.muted)
        }.padding(.vertical, 9).contentShape(Rectangle())
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(item.title), \(item.subtitle), \(unlocked ? "unlocked" : "locked")")
    }
}

private struct BHCollectionDetail: View {
    let root: BHCollectionCard
    @EnvironmentObject private var store: CinderHouseStore
    @Environment(\.dismiss) private var dismiss
    @State private var path: [BHCollectionCard] = []

    private var item: BHCollectionCard { path.last ?? root }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            detailBar()
            BHRule().padding(.horizontal, 20)
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    detailHeader()
                    Text(item.note).font(BHType.body(18)).foregroundStyle(BHInk.white)
                        .fixedSize(horizontal: false, vertical: true)
                    unlockPanel()
                    pairingList()
                }.frame(maxWidth: 620, alignment: .leading).padding(20)
                    .frame(maxWidth: .infinity)
            }.id(item.id).scrollIndicators(.hidden)
        }.background(BHInk.base.ignoresSafeArea()).foregroundStyle(BHInk.white)
            .presentationDragIndicator(.visible)
    }

    private func detailBar() -> some View {
        HStack(spacing: 7) {
            if !path.isEmpty {
                Button {
                    path.removeLast()
                    store.feedback()
                } label: {
                    Image(systemName: "chevron.left").frame(width: 37, height: 44)
                }.buttonStyle(BHPress()).accessibilityLabel("Back")
            }
            BHKicker(title: "Collection / " + kind() + " " + item.catalogNumber, tint: BHInk.ice)
            Spacer()
            Button { dismiss() } label: {
                Image(systemName: "xmark").font(.system(size: 15, weight: .semibold))
                    .frame(width: 44, height: 44).background(BHInk.raised)
            }.buttonStyle(BHPress()).accessibilityLabel("Close entry")
        }.padding(.horizontal, 20).padding(.top, 24).padding(.bottom, 12)
    }

    private func kind() -> String {
        switch item {
        case .recipe: "Recipe"
        case .ingredient: "Ingredient"
        }
    }

    private func detailHeader() -> some View {
        ZStack(alignment: .bottomLeading) {
            detailArtwork()
            VStack(alignment: .leading, spacing: 5) {
                BHKicker(title: item.category, tint: BHInk.ice)
                Text(item.title).font(BHType.display(39)).lineLimit(3).minimumScaleFactor(0.82)
                if case .recipe(let row) = item, row.isSpecial {
                    Label("Special order · +6 points", systemImage: "sparkles")
                        .font(BHType.strong(14)).foregroundStyle(BHInk.ice)
                }
            }.padding(16)
        }
        .frame(maxWidth: .infinity, minHeight: 160, alignment: .bottomLeading)
        .background(BHInk.panel).clipShape(BHBevel(cut: 8))
    }

    @ViewBuilder private func detailArtwork() -> some View {
        switch item {
        case .recipe:
            Color.clear.frame(height: 160)
                .background {
                    GeometryReader { geo in
                        Image("bh-steak").resizable().scaledToFill()
                            .frame(width: geo.size.width, height: geo.size.height).clipped()
                    }
                }.overlay(LinearGradient(colors: [.black.opacity(0.83), .black.opacity(0.35), .clear], startPoint: .bottomLeading, endPoint: .topTrailing))
        case .ingredient:
            ZStack(alignment: .topTrailing) {
                LinearGradient(colors: [BHInk.panel, BHInk.royal.opacity(0.53)], startPoint: .bottomLeading, endPoint: .topTrailing)
                Image(systemName: item.symbol).font(.system(size: 89, weight: .ultraLight))
                    .foregroundStyle(BHInk.ice.opacity(0.25)).padding(12)
            }.frame(height: 160)
        }
    }

    private func unlockPanel() -> some View {
        let unlocked = item.unlocked(in: store.book)
        return VStack(alignment: .leading, spacing: 11) {
            HStack {
                BHKicker(title: "Availability")
                Spacer()
                Label(unlocked ? "Unlocked" : "Locked", systemImage: unlocked ? "checkmark.circle.fill" : "lock")
                    .font(BHType.strong(15)).foregroundStyle(BHInk.ice)
            }
            if unlocked {
                Text(availableText()).font(BHType.body(15)).foregroundStyle(BHInk.muted)
            } else {
                if item.requiredRank > 1 { requirement("House rank", value: store.book.rank, target: item.requiredRank) }
                if item.requiredWins > 0 { requirement("Card trial wins", value: store.book.trialWins, target: item.requiredWins) }
            }
        }.padding(14).background(BHInk.panel)
            .overlay(Rectangle().strokeBorder(BHInk.line))
    }

    private func availableText() -> String {
        switch item {
        case .recipe: "The kitchen can draw this dish for service."
        case .ingredient: "This finish is available on kitchen tickets."
        }
    }

    private func requirement(_ label: String, value: Int, target: Int) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(label).font(BHType.body(15))
                Spacer()
                Text("\(min(value, target)) / \(target)").font(BHType.mono(11)).foregroundStyle(BHInk.ice)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Rectangle().fill(BHInk.line)
                    Rectangle().fill(BHInk.ice).frame(width: geo.size.width * CGFloat(min(value, target)) / CGFloat(target))
                }
            }.frame(height: 3)
        }.accessibilityElement(children: .combine)
    }

    private func pairingList() -> some View {
        VStack(alignment: .leading, spacing: 4) {
            BHKicker(title: pairHeading()).padding(.bottom, 3)
            ForEach(item.pairings) { card in
                Button { show(card) } label: {
                    BHCollectionLine(item: card, unlocked: card.unlocked(in: store.book))
                }.buttonStyle(BHPress())
                BHRule()
            }
        }
    }

    private func pairHeading() -> String {
        switch item {
        case .recipe: "Signature finish"
        case .ingredient: "Recipe pairings"
        }
    }

    private func show(_ card: BHCollectionCard) {
        store.feedback()
        if card == root {
            path.removeAll()
        } else if let i = path.firstIndex(of: card) {
            path = Array(path.prefix(i + 1))
        } else {
            path.append(card)
        }
    }
}
