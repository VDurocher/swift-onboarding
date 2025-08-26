import SwiftUI

/// A single page of content in an onboarding flow.
public struct OnboardingPage: Identifiable, Sendable {
    public let id: String
    public let title: String
    public let subtitle: String
    public let systemImage: String
    public let imageColor: Color
    /// Optional action label shown on the last page instead of "Next".
    public let actionLabel: String?

    public init(
        id: String = UUID().uuidString,
        title: String,
        subtitle: String,
        systemImage: String,
        imageColor: Color = .accentColor,
        actionLabel: String? = nil
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.systemImage = systemImage
        self.imageColor = imageColor
        self.actionLabel = actionLabel
    }
}
