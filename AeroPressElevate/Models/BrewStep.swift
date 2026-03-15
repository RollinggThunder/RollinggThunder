import Foundation

struct BrewStep: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let detail: String
    let duration: TimeInterval
}
