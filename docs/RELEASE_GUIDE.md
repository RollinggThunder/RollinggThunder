# Releasing AeroPress Elevate to the App Store

This guide turns the current prototype into a production-ready iOS app.

## 1) Start with a real Xcode project

1. Open Xcode → **File > New > Project > App**.
2. Product Name: `AeroPressElevate`.
3. Interface: **SwiftUI**.
4. Language: **Swift**.
5. Testing: Enable **Unit Tests** and **UI Tests**.
6. iOS Deployment Target: choose your minimum supported OS (e.g., iOS 17).

Then copy the source folders into the project:

- `AeroPressElevate/Models`
- `AeroPressElevate/ViewModels`
- `AeroPressElevate/Views`
- `AeroPressElevate/Data`

## 2) Add production architecture layers

Split concerns into clear modules/folders:

- **Domain**: recipes, brew profiles, calculators.
- **Data**: repositories, persistence (SwiftData/Core Data), migrations.
- **Services**: notifications, haptics, analytics, crash reporting.
- **UI**: SwiftUI views, reusable components, theming, accessibility.

Recommended patterns:

- MVVM + repository abstraction.
- Protocol-based dependency injection for testability.
- Feature flags for staged rollouts.

## 3) Implement must-have user features for launch

- Custom recipe CRUD (create/edit/delete recipes).
- Local persistence with migration-safe schema.
- Brew history with notes and rating.
- Step notifications (foreground + background fallback alerts).
- Optional haptics/sound cues per step transition.
- Import/export recipes (JSON) for sharing.

## 4) Quality and reliability standards

- Unit tests for timer/session edge cases.
- UI tests for complete brew flows.
- Snapshot tests for key screens (light/dark, dynamic type sizes).
- Performance checks: timer accuracy, memory under long sessions.
- Offline-first behavior (app remains useful without internet).

## 5) Privacy, legal, and compliance

- Add a privacy policy URL (required if collecting analytics or crash data).
- Fill App Privacy in App Store Connect accurately.
- If using tracking SDKs, add ATT flow and `NSUserTrackingUsageDescription`.
- Ensure third-party coffee recipe content has proper licensing/permissions.

## 6) Store readiness

- Final app name, subtitle, and keywords.
- App icon set and launch screen polish.
- Localized screenshots (at least your target market language).
- Marketing copy: onboarding value proposition and feature highlights.
- Age rating, category, support URL, and contact information.

## 7) CI/CD and release flow

- GitHub Actions or Xcode Cloud pipeline:
  - lint
  - build
  - unit tests
  - UI tests
  - archive
- Use TestFlight for beta cohorts.
- Collect feedback and crash reports before production submission.

## 8) Suggested launch milestones

### Milestone A (1-2 weeks)
- App shell, recipe selection, stable timer engine.

### Milestone B (1-2 weeks)
- Custom recipes + persistence + validation.

### Milestone C (1 week)
- Notifications/haptics + accessibility + localization baseline.

### Milestone D (1 week)
- CI/CD + TestFlight + App Store submission assets.

## 9) Post-launch roadmap

- Apple Watch companion step timer.
- Smart grinder/water ratio tools.
- Community recipe sharing.
- Subscription tier for advanced analytics and guided packs.
