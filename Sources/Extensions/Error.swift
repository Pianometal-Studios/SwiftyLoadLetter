//
//  Error.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

import Foundation

public extension Error {

    /// Whether this error reports that the work was canceled rather than that it failed.
    ///
    /// A `CancellationError` comes from a canceled task, and a `URLError` whose code is
    /// `.cancelled` from a request the session gave up on the task's behalf. Any other error thrown
    /// while the current task is already canceled is one more consequence of leaving, since a
    /// connection closed or a store torn down on the way out reports itself as a failure. None of
    /// the three is worth logging, retrying or showing, so a load that catches one can keep what it
    /// last showed. Every other error, a lost connection included, is a failure.
    ///
    /// Read it inside the task that caught the error, where `Task.isCancelled` answers for that
    /// task.
    ///
    /// ## Example
    ///
    /// ```swift
    /// do {
    ///     items = try await store.fetch()
    /// } catch where error.indicatesCancellation {
    ///     return
    /// } catch {
    ///     state = .failed(error)
    /// }
    /// ```
    var indicatesCancellation: Bool {
        self is CancellationError || (self as? URLError)?.code == .cancelled || Task.isCancelled
    }
}
