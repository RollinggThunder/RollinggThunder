import Combine
import Foundation

@MainActor
final class BrewSessionViewModel: ObservableObject {
    @Published var recipe: Recipe
    @Published private(set) var currentStepIndex = 0
    @Published private(set) var remainingStepTime: TimeInterval
    @Published private(set) var isRunning = false
    @Published private(set) var isFinished = false

    private var timerCancellable: AnyCancellable?

    init(recipe: Recipe) {
        self.recipe = recipe
        self.remainingStepTime = recipe.steps.first?.duration ?? 0
    }

    var currentStep: BrewStep? {
        guard recipe.steps.indices.contains(currentStepIndex) else { return nil }
        return recipe.steps[currentStepIndex]
    }

    var progress: Double {
        if isFinished { return 1 }
        guard !recipe.steps.isEmpty else { return 0 }
        return Double(currentStepIndex) / Double(recipe.steps.count)
    }

    func setRecipe(_ newRecipe: Recipe) {
        recipe = newRecipe
        reset()
    }

    func startPause() {
        isRunning ? pause() : start()
    }

    func start() {
        guard !isFinished, !recipe.steps.isEmpty else { return }
        isRunning = true
        timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }

    func pause() {
        isRunning = false
        timerCancellable?.cancel()
        timerCancellable = nil
    }

    func reset() {
        pause()
        currentStepIndex = 0
        remainingStepTime = recipe.steps.first?.duration ?? 0
        isFinished = recipe.steps.isEmpty
    }

    func skipStep() {
        guard !isFinished else { return }
        advanceStep()
    }

    private func tick() {
        guard remainingStepTime > 0 else {
            advanceStep()
            return
        }
        remainingStepTime -= 1
    }

    private func advanceStep() {
        if currentStepIndex + 1 < recipe.steps.count {
            currentStepIndex += 1
            remainingStepTime = recipe.steps[currentStepIndex].duration
        } else {
            finishSession()
        }
    }

    private func finishSession() {
        pause()
        isFinished = true
        remainingStepTime = 0
    }
}
