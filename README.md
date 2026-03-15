# AeroPress Elevate (iOS)

A SwiftUI iOS app concept to improve AeroPress brewing with:

- Curated AeroPress recipes.
- Guided step-by-step brew workflow.
- Built-in timer for each brew step.
- Quick controls: start/pause, skip, reset.

## Project structure

- `AeroPressElevate/Models`: recipe and brew step models.
- `AeroPressElevate/Data`: starter recipe library.
- `AeroPressElevate/ViewModels`: brew session timer logic.
- `AeroPressElevate/Views`: SwiftUI screens and UI components.
- `AeroPressElevateTests`: example unit tests.

## Getting started

1. Create a new **iOS App** in Xcode named `AeroPressElevate` using **SwiftUI**.
2. Replace the generated files with the files from this repository.
3. Ensure the app target name is `AeroPressElevate` so tests import works (`@testable import AeroPressElevate`).
4. Run on iPhone simulator.

## Releasing this as a real App Store app

If your goal is a shippable app (not just a code scaffold), follow the production checklist in:

- `docs/RELEASE_GUIDE.md`

It covers architecture, persistence, notifications/haptics, QA, CI/CD, TestFlight, and App Store submission steps.

## Next feature ideas

- Custom user recipes (CRUD + persistence via SwiftData/Core Data).
- Brew history and ratings.
- Grind and ratio calculator.
- Haptics + notifications between steps.
- Apple Watch companion timer.
