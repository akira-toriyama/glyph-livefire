import Greeting
import XCTest

final class ShoutTests: XCTestCase {
    func testShoutEndsWithAnExclamationMark() {
        XCTAssertEqual(shout("ada"), "HI ADA!")
    }
}
