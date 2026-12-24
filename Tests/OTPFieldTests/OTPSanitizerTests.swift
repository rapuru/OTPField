import XCTest
@testable import OTPField

final class OTPSanitizerTests: XCTestCase {
    func testKeepsDigits() {
        XCTAssertEqual(OTPSanitizer.sanitize("123456", length: 6), "123456")
    }

    func testRemovesLettersSpacesAndDashes() {
        XCTAssertEqual(OTPSanitizer.sanitize("12a-3 4", length: 6), "1234")
    }

    func testCutsToLength() {
        XCTAssertEqual(OTPSanitizer.sanitize("12345678", length: 4), "1234")
    }

    func testRemovesNonASCIIDigits() {
        XCTAssertEqual(OTPSanitizer.sanitize("१२3", length: 6), "3")
    }

    func testEmptyInput() {
        XCTAssertEqual(OTPSanitizer.sanitize("", length: 6), "")
    }
}
