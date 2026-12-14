import Foundation
import Testing
@testable import SwiftyLoadLetter

/// Tests that `Error.indicatesCancellation` is true for a canceled task or request, and for any
/// error caught while the task is canceled, and false for every failure.
@Suite("Error cancellation") struct ErrorCancellationTests {

    /// A failure of the suite's own, so the rule is checked against an error no framework made.
    private struct LoadError: Error {}

    @Test("A canceled task's error and a canceled request's error indicate cancellation")
    func cancellations() {
        #expect(CancellationError().indicatesCancellation)
        #expect(URLError(.cancelled).indicatesCancellation)
    }

    @Test("Lost connections, timeouts and declined sign-ins are failures", arguments: [
        URLError.Code.notConnectedToInternet, .timedOut, .userCancelledAuthentication
    ])
    func urlFailures(_ code: URLError.Code) {
        #expect(!URLError(code).indicatesCancellation)
    }

    @Test("A Cocoa error and a custom error are failures")
    func otherFailures() {
        #expect(!CocoaError(.fileNoSuchFile).indicatesCancellation)
        #expect(!LoadError().indicatesCancellation)
    }

    @Test("The rule reads through an existential")
    func existential() {
        let canceled: any Error = CancellationError()
        let failed: any Error = URLError(.timedOut)
        #expect(canceled.indicatesCancellation)
        #expect(!failed.indicatesCancellation)
    }

    @Test("A failure caught in a canceled task indicates cancellation")
    func failureInCanceledTask() async {
        let task = Task {
            try? await Task.sleep(for: .seconds(10))
            return LoadError().indicatesCancellation
        }
        task.cancel()
        #expect(await task.value)
    }

    @Test("A failure caught in a running task is a failure")
    func failureInRunningTask() async {
        let task = Task { LoadError().indicatesCancellation }
        #expect(await task.value == false)
    }
}
