import XCTest
@testable import SwiftOnboarding

final class OnboardingStorageTests: XCTestCase {

    private func makeSut() -> OnboardingStorage {
        let key = "test-onboarding-\(UUID().uuidString)"
        return OnboardingStorage(key: key, defaults: .standard)
    }

    func testInitialStateIsNotCompleted() {
        let storage = makeSut()
        XCTAssertFalse(storage.isCompleted)
    }

    func testMarkCompletedSetsFlag() {
        let storage = makeSut()
        storage.markCompleted()
        XCTAssertTrue(storage.isCompleted)
    }

    func testResetClearsFlag() {
        let storage = makeSut()
        storage.markCompleted()
        storage.reset()
        XCTAssertFalse(storage.isCompleted)
    }

    func testMultipleInstancesSameKey() {
        let key = "test-shared-\(UUID().uuidString)"
        let a = OnboardingStorage(key: key)
        let b = OnboardingStorage(key: key)
        a.markCompleted()
        XCTAssertTrue(b.isCompleted)
        a.reset()
    }
}
