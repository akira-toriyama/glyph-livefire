import Farewell
import XCTest

final class FarewellTests: XCTestCase {
    func testFarewellNamesTheSubject() {
        XCTAssertEqual(farewell("ada"), "bye ada")
    }
}
