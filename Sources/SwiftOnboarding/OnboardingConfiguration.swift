import SwiftUI

/// Visual and behavioural configuration for the onboarding flow.
public struct OnboardingConfiguration: Sendable {
    /// Label on the forward button (all pages except last).
    public let nextLabel: String
    /// Whether to show the skip button on all pages except the last.
    public let showSkipButton: Bool
    public let skipLabel: String
    public let pageIndicatorColor: Color
    public let backgroundColor: Color

    public init(
        nextLabel: String = "Continue",
        showSkipButton: Bool = true,
        skipLabel: String = "Skip",
        pageIndicatorColor: Color = .accentColor,
        backgroundColor: Color = .clear
    ) {
        self.nextLabel = nextLabel
        self.showSkipButton = showSkipButton
        self.skipLabel = skipLabel
        self.pageIndicatorColor = pageIndicatorColor
        self.backgroundColor = backgroundColor
    }

    public static let `default` = OnboardingConfiguration()
}
