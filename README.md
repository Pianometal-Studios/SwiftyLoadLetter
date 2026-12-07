# 🖨️ SwiftyLoadLetter

> 🤷‍♂️ The [func](https://en.wikipedia.org/wiki/PC_LOAD_LETTER) does that mean?

Inspired by the legendary printer error that drove Peter, Michael, and Samir to the field with a baseball bat — `🖨️ SwiftyLoadLetter` is a Swift utility package for Apple platforms that fills in the gaps left by the standard library and SwiftUI. It provides composable protocols, type-safe extensions on Foundation and SwiftUI types, system-state enums with built-in UI properties, and SwiftUI view helpers — all designed to reduce boilerplate across every Apple platform. No cover sheets required.

```
┌───────────────────────────────────────────────────────────────────┐
│                                                                   │
│   ╔═══════════════════════════════════════════════════════════╗   │
│   ║                                                           ║   │
│   ║     ███████╗██╗    ██╗██╗███████╗████████╗██╗   ██╗       ║   │
│   ║     ██╔════╝██║    ██║██║██╔════╝╚══██╔══╝╚██╗ ██╔╝       ║   │
│   ║     ███████╗██║ █╗ ██║██║█████╗     ██║    ╚████╔╝        ║   │
│   ║     ╚════██║██║███╗██║██║██╔══╝     ██║     ╚██╔╝         ║   │
│   ║     ███████║╚███╔███╔╝██║██║        ██║      ██║          ║   │
│   ║     ╚══════╝ ╚══╝╚══╝ ╚═╝╚═╝        ╚═╝      ╚═╝          ║   │
│   ║                                                           ║   │
│   ║            ╦  ┌─┐┌─┐┌┬┐  ╦  ┌─┐┌┬┐┌┬┐┌─┐┬─┐               ║   │
│   ║            ║  │ │├─┤ ││  ║  ├┤  │  │ ├┤ ├┬┘               ║   │
│   ║            ╩═╝└─┘┴ ┴─┴┘  ╩═╝└─┘ ┴  ┴ └─┘┴┴─               ║   │
│   ║                                                           ║   │
│   ╚═══════════════════════════════════════════════════════════╝   │
│                                                                   │
│            ___                                                    │
│           /   \                                                   │
│          | ( ) |   "Yeah, if you could just go ahead and use      │
│           \___/     this package that'd be greaaaat..."           │
│             |                                                     │
│         ____┴____                                                 │
│        |         |                                                │
│        |   ___   |                                                │
│        |  |TPS|  |                                                │
│        |  |RPT|  |                                                │
│        |__|___|__|                                                │
│           |   |                                                   │
│          _|   |_                                   "...yeah"      │
│                                                                   │
└───────────────────────────────────────────────────────────────────┘
```
---

## ⚙️ Compatibility

### Xcode

![Xcode](https://img.shields.io/badge/Xcode-27.0-blue?logo=xcode)

### Swift

[![Swift Versions](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2FPianometal-Studios%2FSwiftyLoadLetter%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/Pianometal-Studios/SwiftyLoadLetter)
![Approachable Concurrency](https://img.shields.io/badge/Approachable_Concurrency-Yes-darkgreen?logo=swift)
![Strict Concurrency Checking](https://img.shields.io/badge/Strict_Concurrency_Checking-Complete-darkblue?logo=swift)
![Default Actor Isolation](https://img.shields.io/badge/Default_Actor_Isolation-nil-darkred?logo=swift)
![Strict Memory Safety](https://img.shields.io/badge/Strict_Memory_Safety-Yes-darkgreen?logo=swift)

Built in **Swift 6 language mode** with strict memory safety and these upcoming features enabled: `ExistentialAny`, `ImmutableWeakCaptures`, `InferIsolatedConformances`, `InternalImportsByDefault`, `MemberImportVisibility`, and `NonisolatedNonsendingByDefault`.

### Platforms

[![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2FPianometal-Studios%2FSwiftyLoadLetter%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/Pianometal-Studios/SwiftyLoadLetter)

---

## 📥 Installation

![Swift Package Manager](https://img.shields.io/badge/SPM-Compatible-darkgreen.svg?logo=swift)

### Xcode

Add the package via **File → Add Package Dependencies** and enter — no memo from Lumbergh required:

```
https://github.com/Pianometal-Studios/SwiftyLoadLetter.git
```

### Package.swift

```swift
dependencies: [
    .package(
        url: "https://github.com/Pianometal-Studios/SwiftyLoadLetter.git",
        .upToNextMajor(from: .init(2, 0, 0))
    ),
],
targets: [
    .target(name: "MyTarget", dependencies: [.byName(name: "SwiftyLoadLetter")])
]
```

---

## 📚 Documentation

[![Documentation](https://img.shields.io/badge/Documentation-DocC-blue.svg?logo=swift)](https://swiftpackageindex.com/Pianometal-Studios/SwiftyLoadLetter/documentation)

Every public symbol, plus articles on getting started and composing the protocols, is documented on the [Swift Package Index](https://swiftpackageindex.com/Pianometal-Studios/SwiftyLoadLetter/documentation) and kept up to date automatically as the package changes.

Prefer it offline? Build the [DocC](https://www.swift.org/documentation/docc/) catalog in Xcode via **Product → Build Documentation** (⌃⌘D).

---

## 🚀 A Taste

Conform a type to the small protocols it needs, and it drops straight into SwiftUI with no `switch` of your own:

```swift
import SwiftUI
import SwiftyLoadLetter

Label(PressureLevel.critical)                                // icon + name
ColorableLabelView(ConnectionState.connected, color: .green) // tinted label
logger(.network, message: "Request started")                 // categorized os.Logger
```

[Getting Started](https://swiftpackageindex.com/Pianometal-Studios/SwiftyLoadLetter/documentation/swiftyloadletter/gettingstarted) walks through your first conforming type, and [Composing Protocols](https://swiftpackageindex.com/Pianometal-Studios/SwiftyLoadLetter/documentation/swiftyloadletter/composingprotocols) shows how the protocols stack.

---

## 📋 Releases

See the full [release history](https://github.com/Pianometal-Studios/SwiftyLoadLetter/releases) for changelogs and version notes. We went ahead and put them in there, so if you could just go ahead and read those, that'd be great. ☕️

---

## 🤝 Contributing

Contributions of any size are welcome. The [Contributing Guide](CONTRIBUTING.md) covers setup, code style and the PR process; the [Code of Conduct](CODE_OF_CONDUCT.md) governs participation; and security issues go privately through the [Security Policy](SECURITY.md).

---

## 📄 License

[![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

SwiftyLoadLetter is available under the Apache License 2.0. See [LICENSE.txt](LICENSE.txt) for details.
