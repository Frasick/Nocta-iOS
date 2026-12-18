import XCTest
@testable import NoctaCore

final class GiftTests: XCTestCase {
    func testCatalogHasThirtyKinds() {
        XCTAssertEqual(NoctaGiftCatalog.all.count, 30)
        XCTAssertEqual(NoctaGiftCatalog.type(for: "mad_pumpkins")?.catalogID, 5_841_632_504_448_025_405)
    }

    func testRecordJSONRoundTrip() throws {
        let record = NoctaGiftRecord(
            kind: "toy_bear",
            backdrop: "royal",
            pattern: "stars",
            model: "epic",
            attr: "glow",
            sender: 42,
            timestamp: 123,
            fromName: "Nocta",
            fromUsername: "nocta"
        )
        let data = try JSONEncoder().encode(record)
        let decoded = try JSONDecoder().decode(NoctaGiftRecord.self, from: data)
        XCTAssertEqual(decoded.key, record.key)
        XCTAssertEqual(decoded.sender, 42)
        XCTAssertEqual(decoded.fromUsername, "nocta")
    }

    func testSharedFileDecode() throws {
        let json = """
        {"updated":1,"premium":[1],"owners":{"1":[{"kind":"toy_bear","backdrop":"midnight","pattern":"plain","model":"classic","attr":"original","from":2,"ts":3}]}}
        """
        let file = try JSONDecoder().decode(NoctaGiftFile.self, from: Data(json.utf8))
        XCTAssertEqual(file.records(for: 1).count, 1)
        XCTAssertEqual(file.records(for: 1).first?.sender, 2)
    }
}
