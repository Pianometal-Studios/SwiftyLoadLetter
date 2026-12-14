//
//  InstallSource.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 12/14/26.
//  Apache License 2.0
//

import StoreKit

/// Where the running build came from: the App Store, TestFlight or Xcode.
///
/// ``TargetEnvironment/installSource()`` reads it from the app's verified `AppTransaction`, whose
/// environment names the store that signed the build. A build whose transaction can't be read or
/// verified is ``unverified``, so code that gates on the App Store treats it as not one.
///
/// ## Example
///
/// ```swift
/// let source = await TargetEnvironment.installSource()
/// if source == .appStore {
///     requestReview()
/// }
/// ```
@frozen public enum InstallSource:
    String,
    Staticable,
    Searchable,
    Iconable,
    Describable,
    Listable {

    /// Installed from the App Store, where the transaction's environment is `production`.
    case appStore

    /// Installed from TestFlight, where the transaction's environment is `sandbox`.
    case testFlight

    /// Run from Xcode, where the transaction's environment is `xcode`.
    case xcode

    /// The transaction couldn't be read or verified, or named an environment StoreKit added later.
    case unverified

    public static let navigationTitle = "Install Sources"

    public var name: String {
        switch self {
        case .appStore:   "App Store"
        case .testFlight: "TestFlight"
        case .xcode:      "Xcode"
        case .unverified: "Unverified"
        }
    }

    public var icon: String {
        switch self {
        case .appStore:   "arrow.down.app"
        case .testFlight: "testtube.2"
        case .xcode:      "hammer"
        case .unverified: "questionmark.circle"
        }
    }

    public var details: String {
        switch self {
        case .appStore:   "This build was installed from the App Store."
        case .testFlight: "This build was installed from TestFlight."
        case .xcode:      "This build was run from Xcode."
        case .unverified: "Where this build came from couldn't be verified."
        }
    }

    /// The source a verified app transaction's environment names.
    ///
    /// - Parameter environment: The `environment` of a verified `AppTransaction`.
    init(_ environment: AppStore.Environment) {
        switch environment {
        case .production: self = .appStore
        case .sandbox:    self = .testFlight
        case .xcode:      self = .xcode
        default:          self = .unverified
        }
    }
}
