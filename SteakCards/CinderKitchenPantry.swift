import Foundation

extension CinderKitchenLibrary {
    static let ingredients: [CinderKitchenIngredient] = [
        seaSalt(), blackPepper(), garlicButter(), flatParsley(), dijonMustard(),
        shallotJus(), chiveOil(), pickledOnion(), boneMarrow(), greenPeppercorn(),
        tarragonButter(), redWineJus(), cornichon(), cafeButter(), morelCream(),
        chervil(), cognacGlaze(), blackTruffle(), chimichurri(), smokedPaprika(),
        limeZest(), anchoChile(), charredScallion(), oreganoOil(), pebre(),
        corianderSeed(), malbecGlaze(), juniper(), dillButter(), lingonberry(),
        ryeCrumb(), pickledMustardSeed(), horseradishCream(), brownButter(), spruceSalt(),
        cloudberryGlaze(), whiteMiso(), blackSesame(), gingerOil(), ponzu(),
        shiso(), noriSalt(), yuzuKosho(), shiitakeJus(), sansho(),
        rosemary(), lemonOil(), salsaVerde(), caperBerry(), fennelPollen(),
        balsamicGlaze(), pecorino(), calabrianChile(), porciniPowder(), sumac(),
        tahini(), mintOil(), pomegranateMolasses(), preservedLemon(), harissa(),
        zaatar(), dateSyrup(), saffronButter(), coffeeRub(), mapleGlaze(),
        blueCheese(), smokedSalt(), bourbonJus(), cacaoNib(), blackGarlic(),
        chanterelle(), madeiraGlaze(),
    ]

    static func seaSalt() -> CinderKitchenIngredient {
        .init(id: "sea-salt", name: "Sea salt", note: "Crunchy flakes against a deeply browned crust.", family: "Salt", requiredRank: 1, requiredWins: 0)
    }

    static func blackPepper() -> CinderKitchenIngredient {
        .init(id: "black-pepper", name: "Black pepper", note: "Coarsely cracked berries bring a lingering bite.", family: "Spice", requiredRank: 1, requiredWins: 0)
    }

    static func garlicButter() -> CinderKitchenIngredient {
        .init(id: "garlic-butter", name: "Garlic butter", note: "Roasted garlic folded into cultured butter.", family: "Butter", requiredRank: 1, requiredWins: 0)
    }

    static func flatParsley() -> CinderKitchenIngredient {
        .init(id: "flat-parsley", name: "Flat parsley", note: "A bright leafy finish for rich cuts.", family: "Herb", requiredRank: 1, requiredWins: 0)
    }

    static func dijonMustard() -> CinderKitchenIngredient {
        .init(id: "dijon-mustard", name: "Dijon mustard", note: "Smooth, sharp mustard with a mellow finish.", family: "Sauce", requiredRank: 1, requiredWins: 0)
    }

    static func shallotJus() -> CinderKitchenIngredient {
        .init(id: "shallot-jus", name: "Shallot jus", note: "A dark reduction with the sweetness of shallots.", family: "Sauce", requiredRank: 1, requiredWins: 0)
    }

    static func chiveOil() -> CinderKitchenIngredient {
        .init(id: "chive-oil", name: "Chive oil", note: "Green oil with a gentle allium finish.", family: "Oil", requiredRank: 3, requiredWins: 0)
    }

    static func pickledOnion() -> CinderKitchenIngredient {
        .init(id: "pickled-onion", name: "Pickled onion", note: "Thin onion petals bring a clean pink bite.", family: "Pickle", requiredRank: 3, requiredWins: 0)
    }

    static func boneMarrow() -> CinderKitchenIngredient {
        .init(id: "bone-marrow", name: "Bone marrow", note: "Rich marrow gives the pan sauce a satin finish.", family: "Butter", requiredRank: 3, requiredWins: 2)
    }

    static func greenPeppercorn() -> CinderKitchenIngredient {
        .init(id: "green-peppercorn", name: "Green peppercorn", note: "Tender green peppercorns lend a floral warmth.", family: "Spice", requiredRank: 1, requiredWins: 1)
    }

    static func tarragonButter() -> CinderKitchenIngredient {
        .init(id: "tarragon-butter", name: "Tarragon butter", note: "Anise-scented herbs whipped into soft butter.", family: "Butter", requiredRank: 1, requiredWins: 1)
    }

    static func redWineJus() -> CinderKitchenIngredient {
        .init(id: "red-wine-jus", name: "Red wine jus", note: "A slow reduction with red fruit and savory depth.", family: "Sauce", requiredRank: 2, requiredWins: 1)
    }

    static func cornichon() -> CinderKitchenIngredient {
        .init(id: "cornichon", name: "Cornichon", note: "A tiny gherkin with a sharp, snappy crunch.", family: "Pickle", requiredRank: 2, requiredWins: 1)
    }

    static func cafeButter() -> CinderKitchenIngredient {
        .init(id: "cafe-butter", name: "Café butter", note: "An herb butter flecked with capers and mustard.", family: "Butter", requiredRank: 2, requiredWins: 1)
    }

    static func morelCream() -> CinderKitchenIngredient {
        .init(id: "morel-cream", name: "Morel cream", note: "Honeycombed mushrooms steeped in fragrant cream.", family: "Sauce", requiredRank: 3, requiredWins: 1)
    }

    static func chervil() -> CinderKitchenIngredient {
        .init(id: "chervil", name: "Chervil", note: "Soft leaves with a delicate licorice aroma.", family: "Herb", requiredRank: 3, requiredWins: 1)
    }

    static func cognacGlaze() -> CinderKitchenIngredient {
        .init(id: "cognac-glaze", name: "Cognac glaze", note: "A glossy amber reduction with mellow fruit notes.", family: "Glaze", requiredRank: 3, requiredWins: 2)
    }

    static func blackTruffle() -> CinderKitchenIngredient {
        .init(id: "black-truffle", name: "Black truffle", note: "Fine shavings with an earthy, lasting aroma.", family: "Garnish", requiredRank: 4, requiredWins: 2)
    }

    static func chimichurri() -> CinderKitchenIngredient {
        .init(id: "chimichurri", name: "Chimichurri", note: "Fresh parsley, vinegar and oregano cut through the char.", family: "Sauce", requiredRank: 1, requiredWins: 1)
    }

    static func smokedPaprika() -> CinderKitchenIngredient {
        .init(id: "smoked-paprika", name: "Smoked paprika", note: "Sweet red pepper dried over oak wood.", family: "Spice", requiredRank: 2, requiredWins: 1)
    }

    static func limeZest() -> CinderKitchenIngredient {
        .init(id: "lime-zest", name: "Lime zest", note: "Bright ribbons of citrus on the hot crust.", family: "Citrus", requiredRank: 2, requiredWins: 1)
    }

    static func anchoChile() -> CinderKitchenIngredient {
        .init(id: "ancho-chile", name: "Ancho chile", note: "Mild dried chile with a dark raisin note.", family: "Spice", requiredRank: 2, requiredWins: 1)
    }

    static func charredScallion() -> CinderKitchenIngredient {
        .init(id: "charred-scallion", name: "Charred scallion", note: "Blackened tips and sweet onion centers.", family: "Garnish", requiredRank: 3, requiredWins: 1)
    }

    static func oreganoOil() -> CinderKitchenIngredient {
        .init(id: "oregano-oil", name: "Oregano oil", note: "Fresh oregano steeped in aromatic oil.", family: "Oil", requiredRank: 3, requiredWins: 1)
    }

    static func pebre() -> CinderKitchenIngredient {
        .init(id: "pebre", name: "Pebre", note: "A chopped relish of tomato, onion and cilantro.", family: "Sauce", requiredRank: 3, requiredWins: 2)
    }

    static func corianderSeed() -> CinderKitchenIngredient {
        .init(id: "coriander-seed", name: "Coriander seed", note: "Cracked seeds with a warm citrus fragrance.", family: "Spice", requiredRank: 4, requiredWins: 2)
    }

    static func malbecGlaze() -> CinderKitchenIngredient {
        .init(id: "malbec-glaze", name: "Malbec glaze", note: "Dark berries and soft tannins in a glossy reduction.", family: "Glaze", requiredRank: 4, requiredWins: 3)
    }

    static func juniper() -> CinderKitchenIngredient {
        .init(id: "juniper", name: "Juniper", note: "Piney berries balanced by a little sweetness.", family: "Spice", requiredRank: 2, requiredWins: 2)
    }

    static func dillButter() -> CinderKitchenIngredient {
        .init(id: "dill-butter", name: "Dill butter", note: "Cultured butter flecked with fine dill fronds.", family: "Butter", requiredRank: 2, requiredWins: 2)
    }

    static func lingonberry() -> CinderKitchenIngredient {
        .init(id: "lingonberry", name: "Lingonberry", note: "A tart red berry relish with a clean finish.", family: "Fruit", requiredRank: 2, requiredWins: 2)
    }

    static func ryeCrumb() -> CinderKitchenIngredient {
        .init(id: "rye-crumb", name: "Rye crumb", note: "Toasted dark rye adds texture and malt.", family: "Garnish", requiredRank: 3, requiredWins: 2)
    }

    static func pickledMustardSeed() -> CinderKitchenIngredient {
        .init(id: "pickled-mustard-seed", name: "Pickled mustard seed", note: "Tiny golden seeds with a little pop of vinegar.", family: "Pickle", requiredRank: 3, requiredWins: 2)
    }

    static func horseradishCream() -> CinderKitchenIngredient {
        .init(id: "horseradish-cream", name: "Horseradish cream", note: "A cool cream with a freshly grated bite.", family: "Sauce", requiredRank: 3, requiredWins: 2)
    }

    static func brownButter() -> CinderKitchenIngredient {
        .init(id: "brown-butter", name: "Brown butter", note: "Nutty butter solids add a toasted finish.", family: "Butter", requiredRank: 4, requiredWins: 2)
    }

    static func spruceSalt() -> CinderKitchenIngredient {
        .init(id: "spruce-salt", name: "Spruce salt", note: "Fine sea salt perfumed with young spruce tips.", family: "Salt", requiredRank: 4, requiredWins: 3)
    }

    static func cloudberryGlaze() -> CinderKitchenIngredient {
        .init(id: "cloudberry-glaze", name: "Cloudberry glaze", note: "A golden, gently tart berry lacquer.", family: "Glaze", requiredRank: 4, requiredWins: 3)
    }

    static func whiteMiso() -> CinderKitchenIngredient {
        .init(id: "white-miso", name: "White miso", note: "Mellow fermented soybean paste with rounded sweetness.", family: "Paste", requiredRank: 2, requiredWins: 2)
    }

    static func blackSesame() -> CinderKitchenIngredient {
        .init(id: "black-sesame", name: "Black sesame", note: "Toasted seeds with a nutty finish.", family: "Seed", requiredRank: 2, requiredWins: 2)
    }

    static func gingerOil() -> CinderKitchenIngredient {
        .init(id: "ginger-oil", name: "Ginger oil", note: "Fresh ginger brings a bright aromatic edge.", family: "Oil", requiredRank: 3, requiredWins: 2)
    }

    static func ponzu() -> CinderKitchenIngredient {
        .init(id: "ponzu", name: "Ponzu", note: "Citrus, soy and a hint of ocean salinity.", family: "Sauce", requiredRank: 3, requiredWins: 2)
    }

    static func shiso() -> CinderKitchenIngredient {
        .init(id: "shiso", name: "Shiso", note: "Fresh green leaves with mint and basil notes.", family: "Herb", requiredRank: 3, requiredWins: 2)
    }

    static func noriSalt() -> CinderKitchenIngredient {
        .init(id: "nori-salt", name: "Nori salt", note: "Crumbled seaweed carries the scent of the coast.", family: "Salt", requiredRank: 4, requiredWins: 2)
    }

    static func yuzuKosho() -> CinderKitchenIngredient {
        .init(id: "yuzu-kosho", name: "Yuzu kosho", note: "Fragrant citrus peel and a sharp green chile kick.", family: "Paste", requiredRank: 4, requiredWins: 3)
    }

    static func shiitakeJus() -> CinderKitchenIngredient {
        .init(id: "shiitake-jus", name: "Shiitake jus", note: "A concentrated mushroom broth with deep umami.", family: "Sauce", requiredRank: 4, requiredWins: 3)
    }

    static func sansho() -> CinderKitchenIngredient {
        .init(id: "sansho", name: "Sansho", note: "A fragrant pepper with lively lemon notes.", family: "Spice", requiredRank: 5, requiredWins: 4)
    }

    static func rosemary() -> CinderKitchenIngredient {
        .init(id: "rosemary", name: "Rosemary", note: "Fresh needles carry an intense pine aroma.", family: "Herb", requiredRank: 2, requiredWins: 3)
    }

    static func lemonOil() -> CinderKitchenIngredient {
        .init(id: "lemon-oil", name: "Lemon oil", note: "Cold-pressed citrus lifts each slice.", family: "Oil", requiredRank: 3, requiredWins: 3)
    }

    static func salsaVerde() -> CinderKitchenIngredient {
        .init(id: "salsa-verde", name: "Salsa verde", note: "Parsley and capers blended into a bright dressing.", family: "Sauce", requiredRank: 3, requiredWins: 3)
    }

    static func caperBerry() -> CinderKitchenIngredient {
        .init(id: "caper-berry", name: "Caper berry", note: "A briny berry with a delicate crunch.", family: "Pickle", requiredRank: 3, requiredWins: 3)
    }

    static func fennelPollen() -> CinderKitchenIngredient {
        .init(id: "fennel-pollen", name: "Fennel pollen", note: "Golden anise-scented pollen with a soft sweetness.", family: "Spice", requiredRank: 4, requiredWins: 3)
    }

    static func balsamicGlaze() -> CinderKitchenIngredient {
        .init(id: "balsamic-glaze", name: "Balsamic glaze", note: "A sweet-tart reduction of dark grape must.", family: "Glaze", requiredRank: 4, requiredWins: 3)
    }

    static func pecorino() -> CinderKitchenIngredient {
        .init(id: "pecorino", name: "Pecorino", note: "A salty sheep's milk cheese shaved paper thin.", family: "Garnish", requiredRank: 4, requiredWins: 3)
    }

    static func calabrianChile() -> CinderKitchenIngredient {
        .init(id: "calabrian-chile", name: "Calabrian chile", note: "Red chile paste with a fruity, warming kick.", family: "Paste", requiredRank: 5, requiredWins: 4)
    }

    static func porciniPowder() -> CinderKitchenIngredient {
        .init(id: "porcini-powder", name: "Porcini powder", note: "Finely ground mushrooms with a rich forest aroma.", family: "Spice", requiredRank: 5, requiredWins: 4)
    }

    static func sumac() -> CinderKitchenIngredient {
        .init(id: "sumac", name: "Sumac", note: "Deep red berries ground into a bright tart spice.", family: "Spice", requiredRank: 3, requiredWins: 3)
    }

    static func tahini() -> CinderKitchenIngredient {
        .init(id: "tahini", name: "Tahini", note: "Ground sesame brings a smooth, nutty finish.", family: "Sauce", requiredRank: 3, requiredWins: 3)
    }

    static func mintOil() -> CinderKitchenIngredient {
        .init(id: "mint-oil", name: "Mint oil", note: "Fresh mint steeped in light olive oil.", family: "Oil", requiredRank: 3, requiredWins: 3)
    }

    static func pomegranateMolasses() -> CinderKitchenIngredient {
        .init(id: "pomegranate-molasses", name: "Pomegranate molasses", note: "Pomegranate reduced to a tart, dark syrup.", family: "Glaze", requiredRank: 4, requiredWins: 3)
    }

    static func preservedLemon() -> CinderKitchenIngredient {
        .init(id: "preserved-lemon", name: "Preserved lemon", note: "Salt-cured peel with a rounded citrus flavor.", family: "Citrus", requiredRank: 4, requiredWins: 3)
    }

    static func harissa() -> CinderKitchenIngredient {
        .init(id: "harissa", name: "Harissa", note: "Red chile, garlic and fragrant ground spice.", family: "Paste", requiredRank: 4, requiredWins: 3)
    }

    static func zaatar() -> CinderKitchenIngredient {
        .init(id: "zaatar", name: "Za'atar", note: "Thyme and toasted sesame with tangy sumac.", family: "Spice", requiredRank: 5, requiredWins: 4)
    }

    static func dateSyrup() -> CinderKitchenIngredient {
        .init(id: "date-syrup", name: "Date syrup", note: "A dark, caramel-sweet syrup from soft dates.", family: "Glaze", requiredRank: 5, requiredWins: 4)
    }

    static func saffronButter() -> CinderKitchenIngredient {
        .init(id: "saffron-butter", name: "Saffron butter", note: "Golden cultured butter infused with saffron threads.", family: "Butter", requiredRank: 5, requiredWins: 5)
    }

    static func coffeeRub() -> CinderKitchenIngredient {
        .init(id: "coffee-rub", name: "Coffee rub", note: "Roasted coffee with cocoa-like bitterness.", family: "Spice", requiredRank: 3, requiredWins: 4)
    }

    static func mapleGlaze() -> CinderKitchenIngredient {
        .init(id: "maple-glaze", name: "Maple glaze", note: "Warm maple sweetness balanced with soft acidity.", family: "Glaze", requiredRank: 3, requiredWins: 4)
    }

    static func blueCheese() -> CinderKitchenIngredient {
        .init(id: "blue-cheese", name: "Blue cheese", note: "A creamy, sharp crumble that melts on the crust.", family: "Garnish", requiredRank: 4, requiredWins: 4)
    }

    static func smokedSalt() -> CinderKitchenIngredient {
        .init(id: "smoked-salt", name: "Smoked salt", note: "Wood-smoked crystals add depth at the last moment.", family: "Salt", requiredRank: 4, requiredWins: 4)
    }

    static func bourbonJus() -> CinderKitchenIngredient {
        .init(id: "bourbon-jus", name: "Bourbon jus", note: "A mellow oak-scented reduction with pan juices.", family: "Sauce", requiredRank: 4, requiredWins: 4)
    }

    static func cacaoNib() -> CinderKitchenIngredient {
        .init(id: "cacao-nib", name: "Cacao nib", note: "Roasted cacao adds a crisp, bittersweet edge.", family: "Garnish", requiredRank: 5, requiredWins: 4)
    }

    static func blackGarlic() -> CinderKitchenIngredient {
        .init(id: "black-garlic", name: "Black garlic", note: "Soft aged cloves bring mellow, balsamic sweetness.", family: "Paste", requiredRank: 5, requiredWins: 4)
    }

    static func chanterelle() -> CinderKitchenIngredient {
        .init(id: "chanterelle", name: "Chanterelle", note: "Golden mushrooms with a peppery apricot fragrance.", family: "Garnish", requiredRank: 5, requiredWins: 5)
    }

    static func madeiraGlaze() -> CinderKitchenIngredient {
        .init(id: "madeira-glaze", name: "Madeira glaze", note: "A rich fortified wine reduction with toasted notes.", family: "Glaze", requiredRank: 6, requiredWins: 5)
    }
}
