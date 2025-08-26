import SwiftUI

/// A full-screen onboarding flow driven by an array of `OnboardingPage` values.
///
/// ```swift
/// OnboardingView(pages: pages) {
///     UserDefaults.standard.set(true, forKey: "onboardingComplete")
/// }
/// ```
public struct OnboardingView: View {

    private let pages: [OnboardingPage]
    private let configuration: OnboardingConfiguration
    private let onComplete: @MainActor () -> Void

    @State private var currentIndex: Int = 0

    public init(
        pages: [OnboardingPage],
        configuration: OnboardingConfiguration = .default,
        onComplete: @escaping @MainActor () -> Void
    ) {
        self.pages = pages
        self.configuration = configuration
        self.onComplete = onComplete
    }

    private var isLastPage: Bool { currentIndex == pages.count - 1 }
    private var currentPage: OnboardingPage { pages[currentIndex] }

    public var body: some View {
        ZStack(alignment: .bottom) {
            configuration.backgroundColor
                .ignoresSafeArea()

            TabView(selection: $currentIndex) {
                ForEach(Array(pages.enumerated()), id: \.element.id) { index, page in
                    pageContent(page)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: currentIndex)

            VStack(spacing: 16) {
                // Page dots
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentIndex
                                  ? configuration.pageIndicatorColor
                                  : configuration.pageIndicatorColor.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .animation(.spring, value: currentIndex)
                    }
                }

                // Action buttons
                HStack {
                    if configuration.showSkipButton && !isLastPage {
                        Button(configuration.skipLabel) {
                            onComplete()
                        }
                        .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button(isLastPage
                           ? (currentPage.actionLabel ?? "Get Started")
                           : configuration.nextLabel) {
                        if isLastPage {
                            onComplete()
                        } else {
                            withAnimation { currentIndex += 1 }
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal)
            }
            .padding(.bottom, 32)
        }
    }

    private func pageContent(_ page: OnboardingPage) -> some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: page.systemImage)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundStyle(page.imageColor)

            VStack(spacing: 12) {
                Text(page.title)
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)

                Text(page.subtitle)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            Spacer()
            Spacer()
        }
    }
}
