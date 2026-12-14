import Foundation

extension CinderKitchenLibrary {
    static let recipes: [CinderKitchenRecipe] = [
        houseRibeye(), butchersCut(), peppercornStrip(), blackTieFilet(), garlicCap(),
        midnightTournedos(), gardenHanger(), parsleyMinuteSteak(), mustardClubStrip(), railwayFlatIron(),
        shallotMedal(), nightTrainSirloin(), chiveBlade(), greenRoomStrip(), counterSkirt(),
        picklehouseBavette(), marrowCrown(), cellarPorterhouse(), bistroAuPoivre(), peppercornNoisette(),
        tarragonFilet(), leftBankHanger(), bordelaiseStrip(), boulevardRibeye(), marketBavette(),
        bistroTartine(), cafeHanger(), bouillonSirloin(), morelMedallion(), forestClubRibeye(),
        chervilPave(), springBistroFilet(), velvetNewYork(), copperPanSteak(), truffleRossini(),
        midnightTruffleEye(), parrillaSkirt(), greenCoastRibeye(), paprikaFlank(), emberPointStrip(),
        citrusSkirt(), limeGrovePicanha(), anchoFlatIron(), adobeHanger(), scallionVacio(),
        firelineSirloin(), oreganoPicanha(), southPierSkirt(), pebreBoard(), portMarketRibeye(),
        corianderHanger(), coastalTriTip(), vineyardPicanha(), malbecReserve(), juniperBlade(),
        pinewoodStrip(), dillhouseFilet(), dillMeadowSirloin(), lingonberryHanger(), arcticRibeye(),
        ryeCrustStrip(), blackBreadFlatIron(), mustardSeedSkirt(), harborSirloin(), fjordRibeye(),
        icehouseHanger(), brownButterFilet(), copperBirchStrip(), spruceLodgeSteak(), forestEdgePicanha(),
        solsticeMedallion(), cloudberryReserve(), misoButterStrip(), misoMarketSkirt(), sesameFlank(),
        blackSandHanger(), gingerCounterCut(), gingerGardenRibeye(), ponzuTataki(), harborPonzuFilet(),
        shisoGardenSteak(), shisoRibbonStrip(), noriCrustSkirt(), seaGardenFilet(), yuzuRailRibeye(),
        citrusSignalBlade(), shiitakeMedallion(), lanternHanger(), sanshoNightStrip(), pacificTastingCut(),
        rosemaryTagliata(), terraceRibeye(), lemonGroveFilet(), coastalLemonSkirt(), verdeFlatIron(),
        greenTerraceSirloin(), caperCounterSteak(), saltGardenStrip(), fennelHillFilet(), goldenGroveFlank(),
        modenaRibeye(), vineyardRibbonSteak(), pecorinoTagliata(), whiteMarbleStrip(), calabrianSkirt(),
        fireTerraceHanger(), porciniFiorentina(), autumnMarketFilet(), sumacFlatIron(), redDuneSirloin(),
        sesameCourtyardCut(), tahiniRibbonFlank(), mintCourtyardFilet(), oasisStrip(), rubyHanger(),
        pomegranateClubRibeye(), lemonSoukBavette(), goldenArchStrip(), harissaCap(), copperSoukSkirt(),
        zaatarCourtyardSteak(), herbSoukRibeye(), dateGlazedFilet(), oasisTriTip(), saffronPorterhouse(),
        duneReserveMedallion(), nightShiftStrip(), roastersEye(), mapleCounterSkirt(), sugarShackHanger(),
        blueHourFilet(), cellarBlueRibeye(), smokehouseBlade(), lastCallStrip(), bourbonRoomSirloin(),
        barrelAgedBavette(), cacaoNightCap(), darkVelvetFilet(), blackGarlicHanger(), afterHoursRibeye(),
        chanterelleMedal(), goldenRoomStrip(), blueHourReserve(), closingBellFilet(),
    ]

    static func houseRibeye() -> CinderKitchenRecipe {
        .init(id: "house-ribeye", name: "House Ribeye", note: "Ribeye with a crisp-edged potato rosette, finished with sea salt.", cut: "Ribeye", region: "House Classics", ingredientID: "sea-salt", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func butchersCut() -> CinderKitchenRecipe {
        .init(id: "butchers-cut", name: "Butcher's Cut", note: "Flat iron over buttery mash, finished with sea salt.", cut: "Flat iron", region: "House Classics", ingredientID: "sea-salt", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func peppercornStrip() -> CinderKitchenRecipe {
        .init(id: "peppercorn-strip", name: "Peppercorn Strip", note: "Striploin with silky pan jus, finished with black pepper.", cut: "Striploin", region: "House Classics", ingredientID: "black-pepper", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func blackTieFilet() -> CinderKitchenRecipe {
        .init(id: "black-tie-filet", name: "Black Tie Filet", note: "Tenderloin beside a charred shallot, finished with black pepper.", cut: "Tenderloin", region: "House Classics", ingredientID: "black-pepper", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func garlicCap() -> CinderKitchenRecipe {
        .init(id: "garlic-cap", name: "Garlic Cap", note: "Sirloin cap with wilted spinach, finished with garlic butter.", cut: "Sirloin cap", region: "House Classics", ingredientID: "garlic-butter", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func midnightTournedos() -> CinderKitchenRecipe {
        .init(id: "midnight-tournedos", name: "Midnight Tournedos", note: "Tenderloin on a toasted brioche round, finished with garlic butter.", cut: "Tenderloin", region: "House Classics", ingredientID: "garlic-butter", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func gardenHanger() -> CinderKitchenRecipe {
        .init(id: "garden-hanger", name: "Garden Hanger", note: "Hanger with warm fingerlings, finished with flat parsley.", cut: "Hanger", region: "House Classics", ingredientID: "flat-parsley", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func parsleyMinuteSteak() -> CinderKitchenRecipe {
        .init(id: "parsley-minute-steak", name: "Parsley Minute Steak", note: "Top sirloin with shaved shallots, finished with flat parsley.", cut: "Top sirloin", region: "House Classics", ingredientID: "flat-parsley", requiredRank: 2, requiredWins: 0, isSpecial: false)
    }

    static func mustardClubStrip() -> CinderKitchenRecipe {
        .init(id: "mustard-club-strip", name: "Mustard Club Strip", note: "Striploin with a ribbon of mustard cream, finished with dijon mustard.", cut: "Striploin", region: "House Classics", ingredientID: "dijon-mustard", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func railwayFlatIron() -> CinderKitchenRecipe {
        .init(id: "railway-flat-iron", name: "Railway Flat Iron", note: "Flat iron with crisp potato batons, finished with dijon mustard.", cut: "Flat iron", region: "House Classics", ingredientID: "dijon-mustard", requiredRank: 2, requiredWins: 0, isSpecial: false)
    }

    static func shallotMedal() -> CinderKitchenRecipe {
        .init(id: "shallot-medal", name: "Shallot Medal", note: "Tenderloin with a pool of glossy jus, finished with shallot jus.", cut: "Tenderloin", region: "House Classics", ingredientID: "shallot-jus", requiredRank: 1, requiredWins: 0, isSpecial: false)
    }

    static func nightTrainSirloin() -> CinderKitchenRecipe {
        .init(id: "night-train-sirloin", name: "Night Train Sirloin", note: "Top sirloin with roasted pearl onions, finished with shallot jus.", cut: "Top sirloin", region: "House Classics", ingredientID: "shallot-jus", requiredRank: 2, requiredWins: 0, isSpecial: false)
    }

    static func chiveBlade() -> CinderKitchenRecipe {
        .init(id: "chive-blade", name: "Chive Blade", note: "Flat iron with a potato terrine, finished with chive oil.", cut: "Flat iron", region: "House Classics", ingredientID: "chive-oil", requiredRank: 3, requiredWins: 0, isSpecial: false)
    }

    static func greenRoomStrip() -> CinderKitchenRecipe {
        .init(id: "green-room-strip", name: "Green Room Strip", note: "Striploin on a bed of leeks, finished with chive oil.", cut: "Striploin", region: "House Classics", ingredientID: "chive-oil", requiredRank: 4, requiredWins: 1, isSpecial: true)
    }

    static func counterSkirt() -> CinderKitchenRecipe {
        .init(id: "counter-skirt", name: "Counter Skirt", note: "Skirt with crushed baby potatoes, finished with pickled onion.", cut: "Skirt", region: "House Classics", ingredientID: "pickled-onion", requiredRank: 3, requiredWins: 0, isSpecial: false)
    }

    static func picklehouseBavette() -> CinderKitchenRecipe {
        .init(id: "picklehouse-bavette", name: "Picklehouse Bavette", note: "Bavette with torn sourdough, finished with pickled onion.", cut: "Bavette", region: "House Classics", ingredientID: "pickled-onion", requiredRank: 4, requiredWins: 1, isSpecial: true)
    }

    static func marrowCrown() -> CinderKitchenRecipe {
        .init(id: "marrow-crown", name: "Marrow Crown", note: "Ribeye with toasted crumbs, finished with bone marrow.", cut: "Ribeye", region: "House Classics", ingredientID: "bone-marrow", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func cellarPorterhouse() -> CinderKitchenRecipe {
        .init(id: "cellar-porterhouse", name: "Cellar Porterhouse", note: "Porterhouse with a dark marrow jus, finished with bone marrow.", cut: "Porterhouse", region: "House Classics", ingredientID: "bone-marrow", requiredRank: 4, requiredWins: 3, isSpecial: true)
    }

    static func bistroAuPoivre() -> CinderKitchenRecipe {
        .init(id: "bistro-au-poivre", name: "Bistro au Poivre", note: "Striploin with potato gratin, finished with green peppercorn.", cut: "Striploin", region: "Bistro Night", ingredientID: "green-peppercorn", requiredRank: 1, requiredWins: 1, isSpecial: false)
    }

    static func peppercornNoisette() -> CinderKitchenRecipe {
        .init(id: "peppercorn-noisette", name: "Peppercorn Noisette", note: "Tenderloin with celeriac purée, finished with green peppercorn.", cut: "Tenderloin", region: "Bistro Night", ingredientID: "green-peppercorn", requiredRank: 2, requiredWins: 2, isSpecial: true)
    }

    static func tarragonFilet() -> CinderKitchenRecipe {
        .init(id: "tarragon-filet", name: "Tarragon Filet", note: "Tenderloin with thin french fries, finished with tarragon butter.", cut: "Tenderloin", region: "Bistro Night", ingredientID: "tarragon-butter", requiredRank: 1, requiredWins: 1, isSpecial: false)
    }

    static func leftBankHanger() -> CinderKitchenRecipe {
        .init(id: "left-bank-hanger", name: "Left Bank Hanger", note: "Hanger next to a charred leek, finished with tarragon butter.", cut: "Hanger", region: "Bistro Night", ingredientID: "tarragon-butter", requiredRank: 2, requiredWins: 1, isSpecial: false)
    }

    static func bordelaiseStrip() -> CinderKitchenRecipe {
        .init(id: "bordelaise-strip", name: "Bordelaise Strip", note: "Striploin with braised onions, finished with red wine jus.", cut: "Striploin", region: "Bistro Night", ingredientID: "red-wine-jus", requiredRank: 2, requiredWins: 1, isSpecial: false)
    }

    static func boulevardRibeye() -> CinderKitchenRecipe {
        .init(id: "boulevard-ribeye", name: "Boulevard Ribeye", note: "Ribeye on a slice of potato pavé, finished with red wine jus.", cut: "Ribeye", region: "Bistro Night", ingredientID: "red-wine-jus", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func marketBavette() -> CinderKitchenRecipe {
        .init(id: "market-bavette", name: "Market Bavette", note: "Bavette with a chopped gribiche, finished with cornichon.", cut: "Bavette", region: "Bistro Night", ingredientID: "cornichon", requiredRank: 2, requiredWins: 1, isSpecial: false)
    }

    static func bistroTartine() -> CinderKitchenRecipe {
        .init(id: "bistro-tartine", name: "Bistro Tartine", note: "Flank over a warm rye slice, finished with cornichon.", cut: "Flank", region: "Bistro Night", ingredientID: "cornichon", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func cafeHanger() -> CinderKitchenRecipe {
        .init(id: "cafe-hanger", name: "Café Hanger", note: "Hanger with shoestring potatoes, finished with café butter.", cut: "Hanger", region: "Bistro Night", ingredientID: "cafe-butter", requiredRank: 2, requiredWins: 1, isSpecial: false)
    }

    static func bouillonSirloin() -> CinderKitchenRecipe {
        .init(id: "bouillon-sirloin", name: "Bouillon Sirloin", note: "Top sirloin with tender butter lettuce, finished with café butter.", cut: "Top sirloin", region: "Bistro Night", ingredientID: "cafe-butter", requiredRank: 3, requiredWins: 2, isSpecial: true)
    }

    static func morelMedallion() -> CinderKitchenRecipe {
        .init(id: "morel-medallion", name: "Morel Medallion", note: "Tenderloin beside a potato fondant, finished with morel cream.", cut: "Tenderloin", region: "Bistro Night", ingredientID: "morel-cream", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func forestClubRibeye() -> CinderKitchenRecipe {
        .init(id: "forest-club-ribeye", name: "Forest Club Ribeye", note: "Ribeye with crisp shallot rings, finished with morel cream.", cut: "Ribeye", region: "Bistro Night", ingredientID: "morel-cream", requiredRank: 4, requiredWins: 1, isSpecial: false)
    }

    static func chervilPave() -> CinderKitchenRecipe {
        .init(id: "chervil-pave", name: "Chervil Pavé", note: "Flat iron with roasted turnip, finished with chervil.", cut: "Flat iron", region: "Bistro Night", ingredientID: "chervil", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func springBistroFilet() -> CinderKitchenRecipe {
        .init(id: "spring-bistro-filet", name: "Spring Bistro Filet", note: "Tenderloin with buttered garden peas, finished with chervil.", cut: "Tenderloin", region: "Bistro Night", ingredientID: "chervil", requiredRank: 4, requiredWins: 2, isSpecial: true)
    }

    static func velvetNewYork() -> CinderKitchenRecipe {
        .init(id: "velvet-new-york", name: "Velvet New York", note: "Striploin over leek fondue, finished with cognac glaze.", cut: "Striploin", region: "Bistro Night", ingredientID: "cognac-glaze", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func copperPanSteak() -> CinderKitchenRecipe {
        .init(id: "copper-pan-steak", name: "Copper Pan Steak", note: "Top sirloin with sweet carrot coins, finished with cognac glaze.", cut: "Top sirloin", region: "Bistro Night", ingredientID: "cognac-glaze", requiredRank: 4, requiredWins: 3, isSpecial: true)
    }

    static func truffleRossini() -> CinderKitchenRecipe {
        .init(id: "truffle-rossini", name: "Truffle Rossini", note: "Tenderloin on a square of brioche, finished with black truffle.", cut: "Tenderloin", region: "Bistro Night", ingredientID: "black-truffle", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func midnightTruffleEye() -> CinderKitchenRecipe {
        .init(id: "midnight-truffle-eye", name: "Midnight Truffle Eye", note: "Ribeye with mushroom duxelles, finished with black truffle.", cut: "Ribeye", region: "Bistro Night", ingredientID: "black-truffle", requiredRank: 5, requiredWins: 3, isSpecial: true)
    }

    static func parrillaSkirt() -> CinderKitchenRecipe {
        .init(id: "parrilla-skirt", name: "Parrilla Skirt", note: "Skirt with blistered peppers, finished with chimichurri.", cut: "Skirt", region: "Ember Coast", ingredientID: "chimichurri", requiredRank: 1, requiredWins: 1, isSpecial: false)
    }

    static func greenCoastRibeye() -> CinderKitchenRecipe {
        .init(id: "green-coast-ribeye", name: "Green Coast Ribeye", note: "Ribeye with grilled young onions, finished with chimichurri.", cut: "Ribeye", region: "Ember Coast", ingredientID: "chimichurri", requiredRank: 2, requiredWins: 2, isSpecial: true)
    }

    static func paprikaFlank() -> CinderKitchenRecipe {
        .init(id: "paprika-flank", name: "Paprika Flank", note: "Flank with a roasted red pepper, finished with smoked paprika.", cut: "Flank", region: "Ember Coast", ingredientID: "smoked-paprika", requiredRank: 2, requiredWins: 1, isSpecial: false)
    }

    static func emberPointStrip() -> CinderKitchenRecipe {
        .init(id: "ember-point-strip", name: "Ember Point Strip", note: "Striploin with a sweet potato wedge, finished with smoked paprika.", cut: "Striploin", region: "Ember Coast", ingredientID: "smoked-paprika", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func citrusSkirt() -> CinderKitchenRecipe {
        .init(id: "citrus-skirt", name: "Citrus Skirt", note: "Skirt with creamed corn, finished with lime zest.", cut: "Skirt", region: "Ember Coast", ingredientID: "lime-zest", requiredRank: 2, requiredWins: 1, isSpecial: false)
    }

    static func limeGrovePicanha() -> CinderKitchenRecipe {
        .init(id: "lime-grove-picanha", name: "Lime Grove Picanha", note: "Sirloin cap with grilled green beans, finished with lime zest.", cut: "Sirloin cap", region: "Ember Coast", ingredientID: "lime-zest", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func anchoFlatIron() -> CinderKitchenRecipe {
        .init(id: "ancho-flat-iron", name: "Ancho Flat Iron", note: "Flat iron with smoky sweet corn, finished with ancho chile.", cut: "Flat iron", region: "Ember Coast", ingredientID: "ancho-chile", requiredRank: 2, requiredWins: 1, isSpecial: false)
    }

    static func adobeHanger() -> CinderKitchenRecipe {
        .init(id: "adobe-hanger", name: "Adobe Hanger", note: "Hanger with a lime crema, finished with ancho chile.", cut: "Hanger", region: "Ember Coast", ingredientID: "ancho-chile", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func scallionVacio() -> CinderKitchenRecipe {
        .init(id: "scallion-vacio", name: "Scallion Vacio", note: "Flank with crushed peppers, finished with charred scallion.", cut: "Flank", region: "Ember Coast", ingredientID: "charred-scallion", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func firelineSirloin() -> CinderKitchenRecipe {
        .init(id: "fireline-sirloin", name: "Fireline Sirloin", note: "Top sirloin with crisp cassava, finished with charred scallion.", cut: "Top sirloin", region: "Ember Coast", ingredientID: "charred-scallion", requiredRank: 4, requiredWins: 2, isSpecial: true)
    }

    static func oreganoPicanha() -> CinderKitchenRecipe {
        .init(id: "oregano-picanha", name: "Oregano Picanha", note: "Sirloin cap with grilled tomatoes, finished with oregano oil.", cut: "Sirloin cap", region: "Ember Coast", ingredientID: "oregano-oil", requiredRank: 3, requiredWins: 1, isSpecial: false)
    }

    static func southPierSkirt() -> CinderKitchenRecipe {
        .init(id: "south-pier-skirt", name: "South Pier Skirt", note: "Skirt with a warm bean salad, finished with oregano oil.", cut: "Skirt", region: "Ember Coast", ingredientID: "oregano-oil", requiredRank: 4, requiredWins: 1, isSpecial: false)
    }

    static func pebreBoard() -> CinderKitchenRecipe {
        .init(id: "pebre-board", name: "Pebre Board", note: "Flank with a toasted roll, finished with pebre.", cut: "Flank", region: "Ember Coast", ingredientID: "pebre", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func portMarketRibeye() -> CinderKitchenRecipe {
        .init(id: "port-market-ribeye", name: "Port Market Ribeye", note: "Ribeye with grilled squash, finished with pebre.", cut: "Ribeye", region: "Ember Coast", ingredientID: "pebre", requiredRank: 4, requiredWins: 3, isSpecial: true)
    }

    static func corianderHanger() -> CinderKitchenRecipe {
        .init(id: "coriander-hanger", name: "Coriander Hanger", note: "Hanger with golden plantains, finished with coriander seed.", cut: "Hanger", region: "Ember Coast", ingredientID: "coriander-seed", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func coastalTriTip() -> CinderKitchenRecipe {
        .init(id: "coastal-tri-tip", name: "Coastal Tri-Tip", note: "Tri-tip with black bean purée, finished with coriander seed.", cut: "Tri-tip", region: "Ember Coast", ingredientID: "coriander-seed", requiredRank: 5, requiredWins: 3, isSpecial: true)
    }

    static func vineyardPicanha() -> CinderKitchenRecipe {
        .init(id: "vineyard-picanha", name: "Vineyard Picanha", note: "Sirloin cap with a roasted beet, finished with malbec glaze.", cut: "Sirloin cap", region: "Ember Coast", ingredientID: "malbec-glaze", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func malbecReserve() -> CinderKitchenRecipe {
        .init(id: "malbec-reserve", name: "Malbec Reserve", note: "Porterhouse with wood-fired potatoes, finished with malbec glaze.", cut: "Porterhouse", region: "Ember Coast", ingredientID: "malbec-glaze", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func juniperBlade() -> CinderKitchenRecipe {
        .init(id: "juniper-blade", name: "Juniper Blade", note: "Flat iron with celery root mash, finished with juniper.", cut: "Flat iron", region: "Northern Smoke", ingredientID: "juniper", requiredRank: 2, requiredWins: 2, isSpecial: false)
    }

    static func pinewoodStrip() -> CinderKitchenRecipe {
        .init(id: "pinewood-strip", name: "Pinewood Strip", note: "Striploin over creamed cabbage, finished with juniper.", cut: "Striploin", region: "Northern Smoke", ingredientID: "juniper", requiredRank: 3, requiredWins: 3, isSpecial: true)
    }

    static func dillhouseFilet() -> CinderKitchenRecipe {
        .init(id: "dillhouse-filet", name: "Dillhouse Filet", note: "Tenderloin with warm new potatoes, finished with dill butter.", cut: "Tenderloin", region: "Northern Smoke", ingredientID: "dill-butter", requiredRank: 2, requiredWins: 2, isSpecial: false)
    }

    static func dillMeadowSirloin() -> CinderKitchenRecipe {
        .init(id: "dill-meadow-sirloin", name: "Dill Meadow Sirloin", note: "Top sirloin with cucumber ribbons, finished with dill butter.", cut: "Top sirloin", region: "Northern Smoke", ingredientID: "dill-butter", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func lingonberryHanger() -> CinderKitchenRecipe {
        .init(id: "lingonberry-hanger", name: "Lingonberry Hanger", note: "Hanger with potato pancakes, finished with lingonberry.", cut: "Hanger", region: "Northern Smoke", ingredientID: "lingonberry", requiredRank: 2, requiredWins: 2, isSpecial: false)
    }

    static func arcticRibeye() -> CinderKitchenRecipe {
        .init(id: "arctic-ribeye", name: "Arctic Ribeye", note: "Ribeye with roasted parsnips, finished with lingonberry.", cut: "Ribeye", region: "Northern Smoke", ingredientID: "lingonberry", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func ryeCrustStrip() -> CinderKitchenRecipe {
        .init(id: "rye-crust-strip", name: "Rye Crust Strip", note: "Striploin with mustard greens, finished with rye crumb.", cut: "Striploin", region: "Northern Smoke", ingredientID: "rye-crumb", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func blackBreadFlatIron() -> CinderKitchenRecipe {
        .init(id: "black-bread-flat-iron", name: "Black Bread Flat Iron", note: "Flat iron beside a turnip gratin, finished with rye crumb.", cut: "Flat iron", region: "Northern Smoke", ingredientID: "rye-crumb", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func mustardSeedSkirt() -> CinderKitchenRecipe {
        .init(id: "mustard-seed-skirt", name: "Mustard Seed Skirt", note: "Skirt over warm cabbage, finished with pickled mustard seed.", cut: "Skirt", region: "Northern Smoke", ingredientID: "pickled-mustard-seed", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func harborSirloin() -> CinderKitchenRecipe {
        .init(id: "harbor-sirloin", name: "Harbor Sirloin", note: "Top sirloin with soft leeks, finished with pickled mustard seed.", cut: "Top sirloin", region: "Northern Smoke", ingredientID: "pickled-mustard-seed", requiredRank: 4, requiredWins: 3, isSpecial: true)
    }

    static func fjordRibeye() -> CinderKitchenRecipe {
        .init(id: "fjord-ribeye", name: "Fjord Ribeye", note: "Ribeye with a baked potato, finished with horseradish cream.", cut: "Ribeye", region: "Northern Smoke", ingredientID: "horseradish-cream", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func icehouseHanger() -> CinderKitchenRecipe {
        .init(id: "icehouse-hanger", name: "Icehouse Hanger", note: "Hanger with sweet beetroot, finished with horseradish cream.", cut: "Hanger", region: "Northern Smoke", ingredientID: "horseradish-cream", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func brownButterFilet() -> CinderKitchenRecipe {
        .init(id: "brown-butter-filet", name: "Brown Butter Filet", note: "Tenderloin with roasted cauliflower, finished with brown butter.", cut: "Tenderloin", region: "Northern Smoke", ingredientID: "brown-butter", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func copperBirchStrip() -> CinderKitchenRecipe {
        .init(id: "copper-birch-strip", name: "Copper Birch Strip", note: "Striploin with crisp potato skins, finished with brown butter.", cut: "Striploin", region: "Northern Smoke", ingredientID: "brown-butter", requiredRank: 5, requiredWins: 3, isSpecial: true)
    }

    static func spruceLodgeSteak() -> CinderKitchenRecipe {
        .init(id: "spruce-lodge-steak", name: "Spruce Lodge Steak", note: "Flat iron with a parsnip ribbon, finished with spruce salt.", cut: "Flat iron", region: "Northern Smoke", ingredientID: "spruce-salt", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func forestEdgePicanha() -> CinderKitchenRecipe {
        .init(id: "forest-edge-picanha", name: "Forest Edge Picanha", note: "Sirloin cap with buttered barley, finished with spruce salt.", cut: "Sirloin cap", region: "Northern Smoke", ingredientID: "spruce-salt", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func solsticeMedallion() -> CinderKitchenRecipe {
        .init(id: "solstice-medallion", name: "Solstice Medallion", note: "Tenderloin beside glazed carrots, finished with cloudberry glaze.", cut: "Tenderloin", region: "Northern Smoke", ingredientID: "cloudberry-glaze", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func cloudberryReserve() -> CinderKitchenRecipe {
        .init(id: "cloudberry-reserve", name: "Cloudberry Reserve", note: "Porterhouse with a golden potato cake, finished with cloudberry glaze.", cut: "Porterhouse", region: "Northern Smoke", ingredientID: "cloudberry-glaze", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func misoButterStrip() -> CinderKitchenRecipe {
        .init(id: "miso-butter-strip", name: "Miso Butter Strip", note: "Striploin with grilled leeks, finished with white miso.", cut: "Striploin", region: "Pacific Counter", ingredientID: "white-miso", requiredRank: 2, requiredWins: 2, isSpecial: false)
    }

    static func misoMarketSkirt() -> CinderKitchenRecipe {
        .init(id: "miso-market-skirt", name: "Miso Market Skirt", note: "Skirt over sesame rice, finished with white miso.", cut: "Skirt", region: "Pacific Counter", ingredientID: "white-miso", requiredRank: 3, requiredWins: 3, isSpecial: true)
    }

    static func sesameFlank() -> CinderKitchenRecipe {
        .init(id: "sesame-flank", name: "Sesame Flank", note: "Flank with pickled cucumber, finished with black sesame.", cut: "Flank", region: "Pacific Counter", ingredientID: "black-sesame", requiredRank: 2, requiredWins: 2, isSpecial: false)
    }

    static func blackSandHanger() -> CinderKitchenRecipe {
        .init(id: "black-sand-hanger", name: "Black Sand Hanger", note: "Hanger with crisp rice, finished with black sesame.", cut: "Hanger", region: "Pacific Counter", ingredientID: "black-sesame", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func gingerCounterCut() -> CinderKitchenRecipe {
        .init(id: "ginger-counter-cut", name: "Ginger Counter Cut", note: "Flat iron with scallion noodles, finished with ginger oil.", cut: "Flat iron", region: "Pacific Counter", ingredientID: "ginger-oil", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func gingerGardenRibeye() -> CinderKitchenRecipe {
        .init(id: "ginger-garden-ribeye", name: "Ginger Garden Ribeye", note: "Ribeye with braised bok choy, finished with ginger oil.", cut: "Ribeye", region: "Pacific Counter", ingredientID: "ginger-oil", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func ponzuTataki() -> CinderKitchenRecipe {
        .init(id: "ponzu-tataki", name: "Ponzu Tataki", note: "Sirloin cap with shaved daikon, finished with ponzu.", cut: "Sirloin cap", region: "Pacific Counter", ingredientID: "ponzu", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func harborPonzuFilet() -> CinderKitchenRecipe {
        .init(id: "harbor-ponzu-filet", name: "Harbor Ponzu Filet", note: "Tenderloin with a citrus leaf salad, finished with ponzu.", cut: "Tenderloin", region: "Pacific Counter", ingredientID: "ponzu", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func shisoGardenSteak() -> CinderKitchenRecipe {
        .init(id: "shiso-garden-steak", name: "Shiso Garden Steak", note: "Top sirloin with a radish salad, finished with shiso.", cut: "Top sirloin", region: "Pacific Counter", ingredientID: "shiso", requiredRank: 3, requiredWins: 2, isSpecial: false)
    }

    static func shisoRibbonStrip() -> CinderKitchenRecipe {
        .init(id: "shiso-ribbon-strip", name: "Shiso Ribbon Strip", note: "Striploin over chilled soba, finished with shiso.", cut: "Striploin", region: "Pacific Counter", ingredientID: "shiso", requiredRank: 4, requiredWins: 3, isSpecial: true)
    }

    static func noriCrustSkirt() -> CinderKitchenRecipe {
        .init(id: "nori-crust-skirt", name: "Nori Crust Skirt", note: "Skirt with a crisp rice tile, finished with nori salt.", cut: "Skirt", region: "Pacific Counter", ingredientID: "nori-salt", requiredRank: 4, requiredWins: 2, isSpecial: false)
    }

    static func seaGardenFilet() -> CinderKitchenRecipe {
        .init(id: "sea-garden-filet", name: "Sea Garden Filet", note: "Tenderloin with mushrooms and greens, finished with nori salt.", cut: "Tenderloin", region: "Pacific Counter", ingredientID: "nori-salt", requiredRank: 5, requiredWins: 2, isSpecial: false)
    }

    static func yuzuRailRibeye() -> CinderKitchenRecipe {
        .init(id: "yuzu-rail-ribeye", name: "Yuzu Rail Ribeye", note: "Ribeye with grilled cabbage, finished with yuzu kosho.", cut: "Ribeye", region: "Pacific Counter", ingredientID: "yuzu-kosho", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func citrusSignalBlade() -> CinderKitchenRecipe {
        .init(id: "citrus-signal-blade", name: "Citrus Signal Blade", note: "Flat iron with daikon pickles, finished with yuzu kosho.", cut: "Flat iron", region: "Pacific Counter", ingredientID: "yuzu-kosho", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func shiitakeMedallion() -> CinderKitchenRecipe {
        .init(id: "shiitake-medallion", name: "Shiitake Medallion", note: "Tenderloin with soy-glazed carrots, finished with shiitake jus.", cut: "Tenderloin", region: "Pacific Counter", ingredientID: "shiitake-jus", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func lanternHanger() -> CinderKitchenRecipe {
        .init(id: "lantern-hanger", name: "Lantern Hanger", note: "Hanger with toasted buckwheat, finished with shiitake jus.", cut: "Hanger", region: "Pacific Counter", ingredientID: "shiitake-jus", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func sanshoNightStrip() -> CinderKitchenRecipe {
        .init(id: "sansho-night-strip", name: "Sansho Night Strip", note: "Striploin with grilled eggplant, finished with sansho.", cut: "Striploin", region: "Pacific Counter", ingredientID: "sansho", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func pacificTastingCut() -> CinderKitchenRecipe {
        .init(id: "pacific-tasting-cut", name: "Pacific Tasting Cut", note: "Porterhouse beside a ginger rice cake, finished with sansho.", cut: "Porterhouse", region: "Pacific Counter", ingredientID: "sansho", requiredRank: 6, requiredWins: 5, isSpecial: true)
    }

    static func rosemaryTagliata() -> CinderKitchenRecipe {
        .init(id: "rosemary-tagliata", name: "Rosemary Tagliata", note: "Flank over peppery arugula, finished with rosemary.", cut: "Flank", region: "Olive Terrace", ingredientID: "rosemary", requiredRank: 2, requiredWins: 3, isSpecial: false)
    }

    static func terraceRibeye() -> CinderKitchenRecipe {
        .init(id: "terrace-ribeye", name: "Terrace Ribeye", note: "Ribeye with rosemary potatoes, finished with rosemary.", cut: "Ribeye", region: "Olive Terrace", ingredientID: "rosemary", requiredRank: 3, requiredWins: 4, isSpecial: true)
    }

    static func lemonGroveFilet() -> CinderKitchenRecipe {
        .init(id: "lemon-grove-filet", name: "Lemon Grove Filet", note: "Tenderloin with white bean purée, finished with lemon oil.", cut: "Tenderloin", region: "Olive Terrace", ingredientID: "lemon-oil", requiredRank: 3, requiredWins: 3, isSpecial: false)
    }

    static func coastalLemonSkirt() -> CinderKitchenRecipe {
        .init(id: "coastal-lemon-skirt", name: "Coastal Lemon Skirt", note: "Skirt over fennel salad, finished with lemon oil.", cut: "Skirt", region: "Olive Terrace", ingredientID: "lemon-oil", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func verdeFlatIron() -> CinderKitchenRecipe {
        .init(id: "verde-flat-iron", name: "Verde Flat Iron", note: "Flat iron with fingerling potatoes, finished with salsa verde.", cut: "Flat iron", region: "Olive Terrace", ingredientID: "salsa-verde", requiredRank: 3, requiredWins: 3, isSpecial: false)
    }

    static func greenTerraceSirloin() -> CinderKitchenRecipe {
        .init(id: "green-terrace-sirloin", name: "Green Terrace Sirloin", note: "Top sirloin with grilled zucchini, finished with salsa verde.", cut: "Top sirloin", region: "Olive Terrace", ingredientID: "salsa-verde", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func caperCounterSteak() -> CinderKitchenRecipe {
        .init(id: "caper-counter-steak", name: "Caper Counter Steak", note: "Bavette with tomato concassé, finished with caper berry.", cut: "Bavette", region: "Olive Terrace", ingredientID: "caper-berry", requiredRank: 3, requiredWins: 3, isSpecial: false)
    }

    static func saltGardenStrip() -> CinderKitchenRecipe {
        .init(id: "salt-garden-strip", name: "Salt Garden Strip", note: "Striploin on crushed white beans, finished with caper berry.", cut: "Striploin", region: "Olive Terrace", ingredientID: "caper-berry", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func fennelHillFilet() -> CinderKitchenRecipe {
        .init(id: "fennel-hill-filet", name: "Fennel Hill Filet", note: "Tenderloin with a soft polenta cake, finished with fennel pollen.", cut: "Tenderloin", region: "Olive Terrace", ingredientID: "fennel-pollen", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func goldenGroveFlank() -> CinderKitchenRecipe {
        .init(id: "golden-grove-flank", name: "Golden Grove Flank", note: "Flank with grilled citrus, finished with fennel pollen.", cut: "Flank", region: "Olive Terrace", ingredientID: "fennel-pollen", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func modenaRibeye() -> CinderKitchenRecipe {
        .init(id: "modena-ribeye", name: "Modena Ribeye", note: "Ribeye with roasted tomatoes, finished with balsamic glaze.", cut: "Ribeye", region: "Olive Terrace", ingredientID: "balsamic-glaze", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func vineyardRibbonSteak() -> CinderKitchenRecipe {
        .init(id: "vineyard-ribbon-steak", name: "Vineyard Ribbon Steak", note: "Skirt with wilted chicory, finished with balsamic glaze.", cut: "Skirt", region: "Olive Terrace", ingredientID: "balsamic-glaze", requiredRank: 5, requiredWins: 3, isSpecial: false)
    }

    static func pecorinoTagliata() -> CinderKitchenRecipe {
        .init(id: "pecorino-tagliata", name: "Pecorino Tagliata", note: "Sirloin cap over lemon arugula, finished with pecorino.", cut: "Sirloin cap", region: "Olive Terrace", ingredientID: "pecorino", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func whiteMarbleStrip() -> CinderKitchenRecipe {
        .init(id: "white-marble-strip", name: "White Marble Strip", note: "Striploin with fried sage, finished with pecorino.", cut: "Striploin", region: "Olive Terrace", ingredientID: "pecorino", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func calabrianSkirt() -> CinderKitchenRecipe {
        .init(id: "calabrian-skirt", name: "Calabrian Skirt", note: "Skirt with charred sweet peppers, finished with calabrian chile.", cut: "Skirt", region: "Olive Terrace", ingredientID: "calabrian-chile", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func fireTerraceHanger() -> CinderKitchenRecipe {
        .init(id: "fire-terrace-hanger", name: "Fire Terrace Hanger", note: "Hanger with creamy polenta, finished with calabrian chile.", cut: "Hanger", region: "Olive Terrace", ingredientID: "calabrian-chile", requiredRank: 6, requiredWins: 5, isSpecial: true)
    }

    static func porciniFiorentina() -> CinderKitchenRecipe {
        .init(id: "porcini-fiorentina", name: "Porcini Fiorentina", note: "Porterhouse with rosemary beans, finished with porcini powder.", cut: "Porterhouse", region: "Olive Terrace", ingredientID: "porcini-powder", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func autumnMarketFilet() -> CinderKitchenRecipe {
        .init(id: "autumn-market-filet", name: "Autumn Market Filet", note: "Tenderloin with chestnut purée, finished with porcini powder.", cut: "Tenderloin", region: "Olive Terrace", ingredientID: "porcini-powder", requiredRank: 6, requiredWins: 5, isSpecial: true)
    }

    static func sumacFlatIron() -> CinderKitchenRecipe {
        .init(id: "sumac-flat-iron", name: "Sumac Flat Iron", note: "Flat iron with herb couscous, finished with sumac.", cut: "Flat iron", region: "Desert Supper", ingredientID: "sumac", requiredRank: 3, requiredWins: 3, isSpecial: false)
    }

    static func redDuneSirloin() -> CinderKitchenRecipe {
        .init(id: "red-dune-sirloin", name: "Red Dune Sirloin", note: "Top sirloin with a cucumber relish, finished with sumac.", cut: "Top sirloin", region: "Desert Supper", ingredientID: "sumac", requiredRank: 4, requiredWins: 4, isSpecial: true)
    }

    static func sesameCourtyardCut() -> CinderKitchenRecipe {
        .init(id: "sesame-courtyard-cut", name: "Sesame Courtyard Cut", note: "Skirt with charred cauliflower, finished with tahini.", cut: "Skirt", region: "Desert Supper", ingredientID: "tahini", requiredRank: 3, requiredWins: 3, isSpecial: false)
    }

    static func tahiniRibbonFlank() -> CinderKitchenRecipe {
        .init(id: "tahini-ribbon-flank", name: "Tahini Ribbon Flank", note: "Flank over a chickpea salad, finished with tahini.", cut: "Flank", region: "Desert Supper", ingredientID: "tahini", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func mintCourtyardFilet() -> CinderKitchenRecipe {
        .init(id: "mint-courtyard-filet", name: "Mint Courtyard Filet", note: "Tenderloin with pea purée, finished with mint oil.", cut: "Tenderloin", region: "Desert Supper", ingredientID: "mint-oil", requiredRank: 3, requiredWins: 3, isSpecial: false)
    }

    static func oasisStrip() -> CinderKitchenRecipe {
        .init(id: "oasis-strip", name: "Oasis Strip", note: "Striploin with grilled zucchini, finished with mint oil.", cut: "Striploin", region: "Desert Supper", ingredientID: "mint-oil", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func rubyHanger() -> CinderKitchenRecipe {
        .init(id: "ruby-hanger", name: "Ruby Hanger", note: "Hanger with cracked wheat, finished with pomegranate molasses.", cut: "Hanger", region: "Desert Supper", ingredientID: "pomegranate-molasses", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func pomegranateClubRibeye() -> CinderKitchenRecipe {
        .init(id: "pomegranate-club-ribeye", name: "Pomegranate Club Ribeye", note: "Ribeye beside a roasted onion, finished with pomegranate molasses.", cut: "Ribeye", region: "Desert Supper", ingredientID: "pomegranate-molasses", requiredRank: 5, requiredWins: 3, isSpecial: false)
    }

    static func lemonSoukBavette() -> CinderKitchenRecipe {
        .init(id: "lemon-souk-bavette", name: "Lemon Souk Bavette", note: "Bavette with spiced carrots, finished with preserved lemon.", cut: "Bavette", region: "Desert Supper", ingredientID: "preserved-lemon", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func goldenArchStrip() -> CinderKitchenRecipe {
        .init(id: "golden-arch-strip", name: "Golden Arch Strip", note: "Striploin over saffron rice, finished with preserved lemon.", cut: "Striploin", region: "Desert Supper", ingredientID: "preserved-lemon", requiredRank: 5, requiredWins: 4, isSpecial: true)
    }

    static func harissaCap() -> CinderKitchenRecipe {
        .init(id: "harissa-cap", name: "Harissa Cap", note: "Sirloin cap with warm lentils, finished with harissa.", cut: "Sirloin cap", region: "Desert Supper", ingredientID: "harissa", requiredRank: 4, requiredWins: 3, isSpecial: false)
    }

    static func copperSoukSkirt() -> CinderKitchenRecipe {
        .init(id: "copper-souk-skirt", name: "Copper Souk Skirt", note: "Skirt with cool yogurt, finished with harissa.", cut: "Skirt", region: "Desert Supper", ingredientID: "harissa", requiredRank: 5, requiredWins: 3, isSpecial: false)
    }

    static func zaatarCourtyardSteak() -> CinderKitchenRecipe {
        .init(id: "zaatar-courtyard-steak", name: "Za'atar Courtyard Steak", note: "Flat iron with soft flatbread, finished with za'atar.", cut: "Flat iron", region: "Desert Supper", ingredientID: "zaatar", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func herbSoukRibeye() -> CinderKitchenRecipe {
        .init(id: "herb-souk-ribeye", name: "Herb Souk Ribeye", note: "Ribeye with grilled eggplant, finished with za'atar.", cut: "Ribeye", region: "Desert Supper", ingredientID: "zaatar", requiredRank: 6, requiredWins: 5, isSpecial: true)
    }

    static func dateGlazedFilet() -> CinderKitchenRecipe {
        .init(id: "date-glazed-filet", name: "Date Glazed Filet", note: "Tenderloin with a turnip mash, finished with date syrup.", cut: "Tenderloin", region: "Desert Supper", ingredientID: "date-syrup", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func oasisTriTip() -> CinderKitchenRecipe {
        .init(id: "oasis-tri-tip", name: "Oasis Tri-Tip", note: "Tri-tip with toasted almonds, finished with date syrup.", cut: "Tri-tip", region: "Desert Supper", ingredientID: "date-syrup", requiredRank: 6, requiredWins: 5, isSpecial: true)
    }

    static func saffronPorterhouse() -> CinderKitchenRecipe {
        .init(id: "saffron-porterhouse", name: "Saffron Porterhouse", note: "Porterhouse beside a golden potato cake, finished with saffron butter.", cut: "Porterhouse", region: "Desert Supper", ingredientID: "saffron-butter", requiredRank: 5, requiredWins: 5, isSpecial: false)
    }

    static func duneReserveMedallion() -> CinderKitchenRecipe {
        .init(id: "dune-reserve-medallion", name: "Dune Reserve Medallion", note: "Tenderloin with a roasted quince, finished with saffron butter.", cut: "Tenderloin", region: "Desert Supper", ingredientID: "saffron-butter", requiredRank: 6, requiredWins: 6, isSpecial: true)
    }

    static func nightShiftStrip() -> CinderKitchenRecipe {
        .init(id: "night-shift-strip", name: "Night Shift Strip", note: "Striploin with crisp onion rings, finished with coffee rub.", cut: "Striploin", region: "After Hours", ingredientID: "coffee-rub", requiredRank: 3, requiredWins: 4, isSpecial: false)
    }

    static func roastersEye() -> CinderKitchenRecipe {
        .init(id: "roasters-eye", name: "Roaster's Eye", note: "Ribeye with smoked potato mash, finished with coffee rub.", cut: "Ribeye", region: "After Hours", ingredientID: "coffee-rub", requiredRank: 4, requiredWins: 5, isSpecial: true)
    }

    static func mapleCounterSkirt() -> CinderKitchenRecipe {
        .init(id: "maple-counter-skirt", name: "Maple Counter Skirt", note: "Skirt with roasted pumpkin, finished with maple glaze.", cut: "Skirt", region: "After Hours", ingredientID: "maple-glaze", requiredRank: 3, requiredWins: 4, isSpecial: false)
    }

    static func sugarShackHanger() -> CinderKitchenRecipe {
        .init(id: "sugar-shack-hanger", name: "Sugar Shack Hanger", note: "Hanger with griddled cornbread, finished with maple glaze.", cut: "Hanger", region: "After Hours", ingredientID: "maple-glaze", requiredRank: 4, requiredWins: 4, isSpecial: false)
    }

    static func blueHourFilet() -> CinderKitchenRecipe {
        .init(id: "blue-hour-filet", name: "Blue Hour Filet", note: "Tenderloin with an onion confit, finished with blue cheese.", cut: "Tenderloin", region: "After Hours", ingredientID: "blue-cheese", requiredRank: 4, requiredWins: 4, isSpecial: false)
    }

    static func cellarBlueRibeye() -> CinderKitchenRecipe {
        .init(id: "cellar-blue-ribeye", name: "Cellar Blue Ribeye", note: "Ribeye with a warm pear salad, finished with blue cheese.", cut: "Ribeye", region: "After Hours", ingredientID: "blue-cheese", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func smokehouseBlade() -> CinderKitchenRecipe {
        .init(id: "smokehouse-blade", name: "Smokehouse Blade", note: "Flat iron with a baked sweet potato, finished with smoked salt.", cut: "Flat iron", region: "After Hours", ingredientID: "smoked-salt", requiredRank: 4, requiredWins: 4, isSpecial: false)
    }

    static func lastCallStrip() -> CinderKitchenRecipe {
        .init(id: "last-call-strip", name: "Last Call Strip", note: "Striploin with creamed chard, finished with smoked salt.", cut: "Striploin", region: "After Hours", ingredientID: "smoked-salt", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func bourbonRoomSirloin() -> CinderKitchenRecipe {
        .init(id: "bourbon-room-sirloin", name: "Bourbon Room Sirloin", note: "Top sirloin with creamed corn, finished with bourbon jus.", cut: "Top sirloin", region: "After Hours", ingredientID: "bourbon-jus", requiredRank: 4, requiredWins: 4, isSpecial: false)
    }

    static func barrelAgedBavette() -> CinderKitchenRecipe {
        .init(id: "barrel-aged-bavette", name: "Barrel Aged Bavette", note: "Bavette with buttered mushrooms, finished with bourbon jus.", cut: "Bavette", region: "After Hours", ingredientID: "bourbon-jus", requiredRank: 5, requiredWins: 5, isSpecial: true)
    }

    static func cacaoNightCap() -> CinderKitchenRecipe {
        .init(id: "cacao-night-cap", name: "Cacao Night Cap", note: "Sirloin cap with a carrot purée, finished with cacao nib.", cut: "Sirloin cap", region: "After Hours", ingredientID: "cacao-nib", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func darkVelvetFilet() -> CinderKitchenRecipe {
        .init(id: "dark-velvet-filet", name: "Dark Velvet Filet", note: "Tenderloin with glazed onions, finished with cacao nib.", cut: "Tenderloin", region: "After Hours", ingredientID: "cacao-nib", requiredRank: 6, requiredWins: 4, isSpecial: false)
    }

    static func blackGarlicHanger() -> CinderKitchenRecipe {
        .init(id: "black-garlic-hanger", name: "Black Garlic Hanger", note: "Hanger with charred broccoli, finished with black garlic.", cut: "Hanger", region: "After Hours", ingredientID: "black-garlic", requiredRank: 5, requiredWins: 4, isSpecial: false)
    }

    static func afterHoursRibeye() -> CinderKitchenRecipe {
        .init(id: "after-hours-ribeye", name: "After Hours Ribeye", note: "Ribeye with a smoked potato cake, finished with black garlic.", cut: "Ribeye", region: "After Hours", ingredientID: "black-garlic", requiredRank: 6, requiredWins: 5, isSpecial: true)
    }

    static func chanterelleMedal() -> CinderKitchenRecipe {
        .init(id: "chanterelle-medal", name: "Chanterelle Medal", note: "Tenderloin with brown butter gnocchi, finished with chanterelle.", cut: "Tenderloin", region: "After Hours", ingredientID: "chanterelle", requiredRank: 5, requiredWins: 5, isSpecial: false)
    }

    static func goldenRoomStrip() -> CinderKitchenRecipe {
        .init(id: "golden-room-strip", name: "Golden Room Strip", note: "Striploin with sweet corn polenta, finished with chanterelle.", cut: "Striploin", region: "After Hours", ingredientID: "chanterelle", requiredRank: 6, requiredWins: 6, isSpecial: true)
    }

    static func blueHourReserve() -> CinderKitchenRecipe {
        .init(id: "blue-hour-reserve", name: "Blue Hour Reserve", note: "Porterhouse with a layered potato terrine, finished with madeira glaze.", cut: "Porterhouse", region: "After Hours", ingredientID: "madeira-glaze", requiredRank: 6, requiredWins: 5, isSpecial: false)
    }

    static func closingBellFilet() -> CinderKitchenRecipe {
        .init(id: "closing-bell-filet", name: "Closing Bell Filet", note: "Tenderloin with a shallot fondue, finished with madeira glaze.", cut: "Tenderloin", region: "After Hours", ingredientID: "madeira-glaze", requiredRank: 7, requiredWins: 6, isSpecial: true)
    }
}
