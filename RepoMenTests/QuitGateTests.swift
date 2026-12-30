import AppKit
import XCTest
@testable import RepoMen

@MainActor
final class QuitGateTests: XCTestCase {

    private var quits = 0
    private lazy var gate = QuitGate { [unowned self] in quits += 1 }

    func testQuitsAtOnceWhenNothingIsBeingDeleted() {
        XCTAssertEqual(gate.requestQuit(), .terminateNow)
        gate.begin()
        gate.end()
        XCTAssertEqual(gate.requestQuit(), .terminateNow)
        XCTAssertEqual(quits, 0)
    }

    func testWaitsForEverythingThatIsBeingDeleted() {
        gate.begin()
        gate.begin()
        XCTAssertEqual(gate.requestQuit(), .terminateLater)

        gate.end()
        XCTAssertEqual(quits, 0, "the other batch is still running")
        gate.end()
        XCTAssertEqual(quits, 1)
    }

    func testWaitsForABatchThatStartsAfterTheRequest() {
        gate.begin()
        XCTAssertEqual(gate.requestQuit(), .terminateLater)
        gate.begin()
        gate.end()
        XCTAssertEqual(quits, 0)
        gate.end()
        XCTAssertEqual(quits, 1)

        gate.begin()
        gate.end()
        XCTAssertEqual(quits, 1, "the request was answered")
    }
}
