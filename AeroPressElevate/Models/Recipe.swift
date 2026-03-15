import Foundation

struct Recipe: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let coffeeGrams: Int
    let waterGrams: Int
    let grindSize: String
    let waterTempCelsius: Int
    let notes: String
    let steps: [BrewStep]

    var totalBrewTime: TimeInterval {
        steps.reduce(0) { partialResult, step in
            partialResult + step.duration
        }
    }
}
