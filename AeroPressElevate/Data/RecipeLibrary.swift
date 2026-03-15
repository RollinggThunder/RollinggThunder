import Foundation

enum RecipeLibrary {
    static let recipes: [Recipe] = [
        Recipe(
            name: "Classic Smooth Cup",
            coffeeGrams: 17,
            waterGrams: 250,
            grindSize: "Medium-fine",
            waterTempCelsius: 85,
            notes: "Balanced and sweet. Great daily driver.",
            steps: [
                BrewStep(title: "Rinse Filter", detail: "Rinse paper filter and preheat brewer.", duration: 20),
                BrewStep(title: "Bloom", detail: "Add 50g water and stir gently.", duration: 30),
                BrewStep(title: "Main Pour", detail: "Pour remaining water to 250g.", duration: 30),
                BrewStep(title: "Steep", detail: "Insert plunger and wait.", duration: 60),
                BrewStep(title: "Press", detail: "Press slowly until you hear a hiss.", duration: 30)
            ]
        ),
        Recipe(
            name: "Bright Competition Style",
            coffeeGrams: 15,
            waterGrams: 220,
            grindSize: "Medium",
            waterTempCelsius: 92,
            notes: "Higher temp for fruit-forward acidity.",
            steps: [
                BrewStep(title: "Prep", detail: "Rinse filter and set brewer inverted.", duration: 25),
                BrewStep(title: "First Pour", detail: "Add coffee and 80g water.", duration: 25),
                BrewStep(title: "Agitation", detail: "Stir 10x for even extraction.", duration: 15),
                BrewStep(title: "Second Pour", detail: "Add remaining water to 220g.", duration: 20),
                BrewStep(title: "Steep", detail: "Cap and wait before flipping.", duration: 70),
                BrewStep(title: "Flip + Press", detail: "Flip carefully and press for 35 sec.", duration: 35)
            ]
        ),
        Recipe(
            name: "Strong Latte Base",
            coffeeGrams: 20,
            waterGrams: 150,
            grindSize: "Fine",
            waterTempCelsius: 88,
            notes: "Concentrated base for milk drinks.",
            steps: [
                BrewStep(title: "Prep", detail: "Preheat mug and rinse filter.", duration: 20),
                BrewStep(title: "Pour", detail: "Add all water and stir thoroughly.", duration: 25),
                BrewStep(title: "Steep", detail: "Let coffee extract.", duration: 75),
                BrewStep(title: "Press", detail: "Press firmly for rich concentrate.", duration: 35)
            ]
        )
    ]
}
