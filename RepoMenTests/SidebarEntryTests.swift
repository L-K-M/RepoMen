import XCTest
@testable import RepoMen

final class SidebarEntryTests: XCTestCase {

    /// Reclaim Checked… depends on this, in the toolbar and in the menu.
    func testPanesWithoutTheItemTableAreKnown() {
        XCTAssertTrue(SidebarEntry.all.showsItems)
        for category in ArtifactCategory.allCases {
            XCTAssertTrue(SidebarEntry.category(category).showsItems)
        }
        XCTAssertFalse(SidebarEntry.snapshots.showsItems)
        XCTAssertFalse(SidebarEntry.managedStorage.showsItems)
    }
}
