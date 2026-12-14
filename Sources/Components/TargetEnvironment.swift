//
//  TargetEnvironment.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 9/7/26.
//  Apache License 2.0
//

import Foundation
import StoreKit

/// A namespace describing the build environment the app is currently running in.
///
/// `TargetEnvironment` answers questions about *how* the running binary was built and
/// distributed, rather than *what* it contains — the natural companion to ``MainBundle``,
/// which reads the bundle’s own metadata.
///
/// ## Use Cases
/// - Gating diagnostic or developer-only UI to debug builds.
/// - Skipping network and persistence work while rendering SwiftUI previews.
/// - Telling an App Store build from a TestFlight build or one run from Xcode.
/// - Detecting an iPhone or iPad app running on Apple Vision Pro or a Mac.
@frozen public enum TargetEnvironment: Sendable {
    
    /// Indicates whether the binary was compiled with the `DEBUG` flag.
    ///
    /// - Returns: `true` in debug builds; otherwise `false`.
    ///
    /// - Note: A release build distributed through TestFlight also returns `false`.
    ///   Use ``isTestFlight()`` to identify a TestFlight build.
    public static var isDebug: Bool {
#if DEBUG
        return true
#else
        return false
#endif
    }
    
    /// Indicates whether the process is rendering a SwiftUI preview in Xcode.
    ///
    /// - Returns: `true` when Xcode sets `XCODE_RUNNING_FOR_PREVIEWS`; otherwise `false`.
    public static var isPreview: Bool {
        ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
    }
    
    /// Indicates whether an iPhone or iPad app is running on Apple Vision Pro.
    ///
    /// - Returns: `true` for a compatible iOS app running on visionOS; otherwise `false`.
    public static var isiOSAppOnVisionPro: Bool {
        ProcessInfo.processInfo.isiOSAppOnVision
    }
    
    /// Indicates whether an iPhone or iPad app is running on a Mac.
    ///
    /// - Returns: `true` for an iOS app running on macOS; otherwise `false`, including for a
    ///   Mac Catalyst app, which `ProcessInfo.isMacCatalystApp` identifies.
    public static var isiOSAppOnMac: Bool {
        ProcessInfo.processInfo.isiOSAppOnMac
    }
    
    /// Where the running build came from, read from StoreKit's `AppTransaction`.
    ///
    /// The transaction's environment is `.production` for an App Store build, `.sandbox` for a
    /// TestFlight build and `.xcode` for a build run from Xcode. A transaction that can't be read
    /// or verified is logged and answers ``InstallSource/unverified``.
    ///
    /// Call it from a task, never from a view's `body`, because StoreKit answers asynchronously.
    ///
    /// ## Example
    ///
    /// ```swift
    /// .task {
    ///     source = await TargetEnvironment.installSource()
    /// }
    /// ```
    ///
    /// - Returns: The source the verified transaction names, or ``InstallSource/unverified``.
    public static func installSource() async -> InstallSource {
        do {
            guard case .verified(let transaction) = try await AppTransaction.shared else {
                logger(.swift, message: "Unable to verify AppTransaction")
                return .unverified
            }
            return InstallSource(transaction.environment)
        } catch {
            logger(.swift, error: error)
            return .unverified
        }
    }

    /// Indicates whether the app was installed through TestFlight.
    ///
    /// - Returns: `true` when ``installSource()`` is ``InstallSource/testFlight``; otherwise
    ///   `false`, including for a build run from Xcode.
    public static func isTestFlight() async -> Bool {
        await installSource() == .testFlight
    }

    /// Indicates whether the app was installed from the App Store.
    ///
    /// - Returns: `true` when ``installSource()`` is ``InstallSource/appStore``; otherwise
    ///   `false`, including when the transaction can't be verified.
    public static func isAppStore() async -> Bool {
        await installSource() == .appStore
    }
}
