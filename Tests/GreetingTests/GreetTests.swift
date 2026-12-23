import Greeting
import XCTest

final class GreetTests: XCTestCase {
    func testGreetKeepsTheCase() {
        XCTAssertEqual(greet("Ada"), "hi Ada")
    }
}
