import AppKit

/// Holds back quitting while something is being deleted. A batch that is cut off
/// midway would leave half-deleted folders behind.
///
/// Everything that deletes takes part here, whether started by hand, by a watched
/// folder or in the snapshots pane. A requested quit waits for the last of them.
@MainActor
final class QuitGate {

    static let shared = QuitGate {
        NSApplication.shared.reply(toApplicationShouldTerminate: true)
    }

    private var activeCount = 0
    private var isQuitRequested = false
    private let quit: () -> Void

    init(quit: @escaping () -> Void) {
        self.quit = quit
    }

    /// Call before deleting, and `end()` when it is over, whatever came of it.
    func begin() {
        activeCount += 1
    }

    func end() {
        activeCount -= 1
        guard isQuitRequested, activeCount == 0 else { return }
        isQuitRequested = false
        quit()
    }

    /// The answer to a quit request.
    func requestQuit() -> NSApplication.TerminateReply {
        guard activeCount > 0 else { return .terminateNow }
        isQuitRequested = true
        return .terminateLater
    }
}
