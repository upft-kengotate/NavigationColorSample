# Repository Guidelines

## Project Structure & Module Organization
`NavigationColorSample/` contains the app source for a single UIKit iOS target. Key files are `AppDelegate.swift`, `SceneDelegate.swift`, `ViewController.swift`, `Info.plist`, `Base.lproj/*.storyboard`, and `Assets.xcassets/`. The Xcode project lives in `NavigationColorSample.xcodeproj/`. There is currently no `Tests/` or `UITests/` target, so add new test bundles at the repository root when test coverage is introduced.

## Build, Test, and Development Commands
Use Xcode 26 or the matching command line tools.

- `xcodebuild -project NavigationColorSample.xcodeproj -scheme NavigationColorSample -configuration Debug build`
  Builds the app from the command line.
- `xcodebuild -project NavigationColorSample.xcodeproj -scheme NavigationColorSample -destination 'platform=iOS Simulator,name=iPhone 16' build`
  Verifies the app builds for Simulator.
- `open NavigationColorSample.xcodeproj`
  Opens the project in Xcode for storyboard editing and interactive runs.

There is no test target yet, so `xcodebuild test` will require adding one first.

## Coding Style & Naming Conventions
Follow standard Swift and Xcode defaults: 4-space indentation, one top-level type per file, and `UpperCamelCase` for types with `lowerCamelCase` for methods and properties. Keep view lifecycle logic inside view controllers and move reusable navigation styling into focused helpers or extensions when it grows. Prefer editing storyboard-backed UI in Xcode; avoid manual `.pbxproj` edits unless a change cannot be made from the IDE.

## Testing Guidelines
Add XCTest-based unit or UI tests for any non-trivial behavior changes. Name test files after the production type, for example `ViewControllerTests.swift`, and use method names like `test_navigationBarUsesExpectedTintColor()`. Until test targets exist, include manual verification steps in pull requests, especially for navigation and appearance changes on Simulator.

## Commit & Pull Request Guidelines
Git history currently starts with `Initial Commit`, so use the shared repository convention going forward: `[種類] 変更内容の説明` such as `[fix] ナビゲーションバー色の適用漏れを修正`. Keep PRs focused, describe user-visible behavior changes, link related issues, and attach screenshots for storyboard or UI appearance updates.
