import Greeting
import XCTest

final class GreetingTests: XCTestCase {
    func testGreetNamesTheSubject() {
        XCTAssertEqual(greet("ada"), "hi ada")
    }
}
