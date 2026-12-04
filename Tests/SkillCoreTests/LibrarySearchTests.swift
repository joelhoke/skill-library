import XCTest
@testable import SkillCore

final class LibrarySearchTests: XCTestCase {
    func testWordsCanMatchDifferentFieldsRegardlessOfOrder() {
        let fields = ["Résumé tailoring", "Writing", "/Projects/Job Search", "Python"]
        XCTAssertTrue(LibrarySearch.matches("  PYTHON resume\nwriting ", fields: fields))
        XCTAssertFalse(LibrarySearch.matches("resume video", fields: fields))
    }
    func testEmptyQueryShowsAllEntries() {
        XCTAssertTrue(LibrarySearch.matches(" \n\t", fields: []))
        XCTAssertFalse(LibrarySearch.matches("missing", fields: []))
    }
    func testPathsAndPunctuationAreLiteral() {
        XCTAssertTrue(LibrarySearch.matches(".agents/skills", fields: ["/project/.agents/skills/writing"]))
        XCTAssertFalse(LibrarySearch.matches(".*", fields: ["Any project"]))
    }
}
