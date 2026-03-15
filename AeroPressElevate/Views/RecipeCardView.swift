import SwiftUI

struct RecipeCardView: View {
    let recipe: Recipe

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(recipe.name)
                .font(.headline)
            Text("\(recipe.coffeeGrams)g coffee • \(recipe.waterGrams)g water")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text("\(recipe.grindSize) grind • \(recipe.waterTempCelsius)°C")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(recipe.notes)
                .font(.footnote)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
