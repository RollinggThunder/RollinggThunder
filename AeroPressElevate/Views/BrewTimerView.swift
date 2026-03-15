import SwiftUI

struct BrewTimerView: View {
    @StateObject private var viewModel = BrewSessionViewModel(recipe: RecipeLibrary.recipes[0])

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    recipePicker
                    statusCard
                    controls
                    stepsList
                }
                .padding()
            }
            .navigationTitle("AeroPress Elevate")
        }
    }

    private var recipePicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Recipe")
                .font(.title3.bold())
            Picker("Recipe", selection: Binding(
                get: { viewModel.recipe },
                set: { viewModel.setRecipe($0) }
            )) {
                ForEach(RecipeLibrary.recipes) { recipe in
                    Text(recipe.name).tag(recipe)
                }
            }
            .pickerStyle(.menu)
            RecipeCardView(recipe: viewModel.recipe)
        }
    }

    private var statusCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let step = viewModel.currentStep {
                Text("Step \(viewModel.currentStepIndex + 1): \(step.title)")
                    .font(.headline)
                Text(step.detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                Text("No steps configured")
                    .font(.headline)
            }

            Text(timeString(viewModel.remainingStepTime))
                .font(.system(size: 44, weight: .bold, design: .rounded))
                .monospacedDigit()

            ProgressView(value: viewModel.progress)

            if viewModel.isFinished {
                Label("Brew complete. Enjoy your coffee!", systemImage: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.orange.opacity(0.1), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var controls: some View {
        HStack(spacing: 12) {
            Button(viewModel.isRunning ? "Pause" : "Start") {
                viewModel.startPause()
            }
            .buttonStyle(.borderedProminent)

            Button("Skip") {
                viewModel.skipStep()
            }
            .buttonStyle(.bordered)

            Button("Reset") {
                viewModel.reset()
            }
            .buttonStyle(.bordered)
        }
    }

    private var stepsList: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Brew Steps")
                .font(.title3.bold())
            ForEach(Array(viewModel.recipe.steps.enumerated()), id: \.element.id) { index, step in
                HStack(alignment: .top) {
                    Image(systemName: index == viewModel.currentStepIndex ? "timer.circle.fill" : "circle")
                        .foregroundStyle(index == viewModel.currentStepIndex ? .orange : .secondary)
                    VStack(alignment: .leading) {
                        Text(step.title)
                            .font(.headline)
                        Text(step.detail)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(timeString(step.duration))
                        .font(.caption.monospacedDigit())
                }
                .padding(.vertical, 4)
            }
        }
    }

    private func timeString(_ duration: TimeInterval) -> String {
        let totalSeconds = max(Int(duration), 0)
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

#Preview {
    BrewTimerView()
}
