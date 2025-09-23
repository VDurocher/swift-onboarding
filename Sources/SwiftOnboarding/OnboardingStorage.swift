import Foundation

/// Persists onboarding completion state in `UserDefaults`.
///
/// ```swift
/// let storage = OnboardingStorage(key: "com.myapp.onboardingDone")
/// if !storage.isCompleted {
///     showOnboarding()
/// }
/// storage.markCompleted()
/// ```
public struct OnboardingStorage: Sendable {
    private let key: String
    private let defaults: UserDefaults

    public init(key: String, defaults: UserDefaults = .standard) {
        self.key = key
        self.defaults = defaults
    }

    /// Returns true if onboarding has been marked as completed.
    public var isCompleted: Bool {
        defaults.bool(forKey: key)
    }

    /// Marks onboarding as completed — subsequent `isCompleted` calls return `true`.
    public func markCompleted() {
        defaults.set(true, forKey: key)
    }

    /// Resets completion state — useful for testing or re-triggering onboarding.
    public func reset() {
        defaults.removeObject(forKey: key)
    }
}
