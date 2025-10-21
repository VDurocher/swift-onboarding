# SwiftOnboarding

> Drop-in SwiftUI onboarding flow for iOS and macOS. Configurable, zero-dependency, Swift 6.

[![Swift 6.0](https://img.shields.io/badge/Swift-6.0-orange.svg)](https://swift.org)
[![Platforms](https://img.shields.io/badge/Platforms-iOS%20%7C%20macOS-blue.svg)](https://developer.apple.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## Quick Start

```swift
import SwiftOnboarding
import SwiftUI

let pages = [
    OnboardingPage(
        title: "Welcome",
        subtitle: "The fastest way to get started.",
        systemImage: "star.fill",
        imageColor: .yellow
    ),
    OnboardingPage(
        title: "Stay in sync",
        subtitle: "Your data, everywhere.",
        systemImage: "icloud.fill",
        imageColor: .blue
    ),
    OnboardingPage(
        title: "You're all set",
        subtitle: "Tap below to jump in.",
        systemImage: "checkmark.circle.fill",
        imageColor: .green,
        actionLabel: "Get Started"
    )
]

struct ContentView: View {
    @State private var showOnboarding = !OnboardingStorage(key: "v1.done").isCompleted

    var body: some View {
        MainView()
            .fullScreenCover(isPresented: $showOnboarding) {
                OnboardingView(pages: pages) {
                    OnboardingStorage(key: "v1.done").markCompleted()
                    showOnboarding = false
                }
            }
    }
}
```

## Installation

```swift
.package(url: "https://github.com/VDurocher/swift-onboarding.git", from: "1.0.0")
```

---

MIT — [@VDurocher](https://github.com/VDurocher)
