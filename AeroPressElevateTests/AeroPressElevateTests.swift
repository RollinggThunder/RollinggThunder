import XCTest
@testable import AeroPressElevate

@MainActor
final class AeroPressElevateTests: XCTestCase {
    func testRecipeTotalBrewTime() {
        let recipe = RecipeLibrary.recipes[0]
        XCTAssertEqual(recipe.totalBrewTime, 170)
    }

    func testSkippingAllStepsFinishesSession() {
        let recipe = RecipeLibrary.recipes[2]
        let viewModel = BrewSessionViewModel(recipe: recipe)

        XCTAssertFalse(viewModel.isFinished)
        for _ in recipe.steps {
            viewModel.skipStep()
        }

        XCTAssertTrue(viewModel.isFinished)
        XCTAssertEqual(viewModel.remainingStepTime, 0)
    }

    func testResetReturnsToFirstStep() {
        let recipe = RecipeLibrary.recipes[1]
        let viewModel = BrewSessionViewModel(recipe: recipe)

        viewModel.skipStep()
        viewModel.skipStep()
        XCTAssertEqual(viewModel.currentStepIndex, 2)

        viewModel.reset()

        XCTAssertEqual(viewModel.currentStepIndex, 0)
        XCTAssertEqual(viewModel.remainingStepTime, recipe.steps[0].duration)
    }

    func testProgressIsOneWhenFinished() {
        let recipe = RecipeLibrary.recipes[0]
        let viewModel = BrewSessionViewModel(recipe: recipe)

        for _ in recipe.steps {
            viewModel.skipStep()
        }

        XCTAssertEqual(viewModel.progress, 1)
    }

    func testEmptyRecipeCannotStart() {
        let emptyRecipe = Recipe(
            name: "Empty",
            coffeeGrams: 0,
            waterGrams: 0,
            grindSize: "N/A",
            waterTempCelsius: 0,
            notes: "",
            steps: []
        )
        let viewModel = BrewSessionViewModel(recipe: emptyRecipe)

        viewModel.start()

        XCTAssertFalse(viewModel.isRunning)
        XCTAssertEqual(viewModel.progress, 0)
    }
}
