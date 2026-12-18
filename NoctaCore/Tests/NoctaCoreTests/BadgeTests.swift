import XCTest
@testable import NoctaCore

final class BadgeTests: XCTestCase {
    func testBadgeDefaults() throws {
        let json = #"{"id":1,"label":"NOCTA"}"#
        let badge = try JSONDecoder().decode(NoctaBadge.self, from: Data(json.utf8))
        XCTAssertEqual(badge.userID, 1)
        XCTAssertEqual(badge.label, "NOCTA")
        XCTAssertEqual(badge.backgroundHex, "#F1C453")
    }

    func testHexColor() {
        let color = NoctaHexColor(hex: "#E0483F")
        XCTAssertNotNil(color)
        XCTAssertEqual(color?.hex, "#E0483F")
    }
}
