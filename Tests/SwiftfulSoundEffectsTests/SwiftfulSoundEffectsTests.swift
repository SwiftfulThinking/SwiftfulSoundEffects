import Testing
@testable import SwiftfulSoundEffects

@Suite("Array.findNext")
struct FindNextTests {

    @Test func findsFromStartIndex() {
        let result = ["a", "b", "a", "b"].findNext(startingAt: 1, where: { $0 == "a" })
        #expect(result?.index == 2)
    }

    @Test func wrapsAroundToStart() {
        let result = ["a", "b", "b"].findNext(startingAt: 1, where: { $0 == "a" })
        #expect(result?.index == 0)
    }

    /// Regression: tearing down one sound shrinks the shared player array, leaving another sound's saved
    /// index past the end. This used to crash with "Range requires lowerBound <= upperBound".
    @Test func startIndexPastEndWrapsInsteadOfCrashing() {
        let result = ["a", "b"].findNext(startingAt: 7, where: { $0 == "b" })
        #expect(result?.index == 1)
    }

    @Test func startIndexEqualToCount() {
        let result = ["a", "b"].findNext(startingAt: 2, where: { $0 == "a" })
        #expect(result?.index == 0)
    }

    @Test func emptyArrayReturnsNil() {
        let result = [String]().findNext(startingAt: 3, where: { $0 == "a" })
        #expect(result == nil)
    }

    @Test func noMatchReturnsNil() {
        let result = ["a", "b"].findNext(startingAt: 1, where: { $0 == "c" })
        #expect(result == nil)
    }
}
