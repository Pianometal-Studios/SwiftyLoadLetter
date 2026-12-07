//
//  Imageable.swift
//  SwiftyLoadLetter
//
//  Created by Kyle Lovely on 1/7/26.
//  Apache License 2.0
//

public import SwiftUI

/// A lightweight protocol that marks a type as capable of providing a SwiftUI image resource.
///
/// Conforming types expose a single `image` property that returns an `ImageResource`,
/// which can be used to construct a SwiftUI `Image`.
///
/// ## Use Cases
/// - Abstract image retrieval logic away from view code.
/// - Provide a consistent image for enums or models (e.g., tab bar items, list rows).
/// - Centralize asset references to avoid hard‑coded strings and improve type safety.
///
/// ## Example
/// ```swift
/// enum Tab: Imageable {
///
///     case home
///     case settings
///
///     var image: ImageResource {
///         switch self {
///         case .home: .homeIcon
///         case .settings: .settingsIcon
///         }
///     }
/// }
/// ```
public protocol Imageable {
    
    /// An asset-catalog `ImageResource` representing the conforming type.
    ///
    /// - Note: The requirement is `@MainActor`, so read it on the main actor.
    @MainActor var image: ImageResource { get }
}
