// Copyright 2025–2026 Skip
// SPDX-License-Identifier: MPL-2.0
#if !ROBOLECTRIC && canImport(CoreGraphics)
import CoreGraphics
#endif

// Modifiers that shared SwiftUI code uses for hit shapes, ideal-size layout,
// tooltips and layout priority. Compose has no bridged equivalent for them
// yet, so the view is returned unchanged: the code compiles for Android and
// the view keeps the size and hit area its layout gives it.

/// The kinds of interaction a content shape applies to.
public struct ContentShapeKinds : OptionSet, Sendable {
    public let rawValue: Int

    public init(rawValue: Int) {
        self.rawValue = rawValue
    }

    public static let interaction = ContentShapeKinds(rawValue: 1 << 0)
    public static let dragPreview = ContentShapeKinds(rawValue: 1 << 1)
    public static let contextMenuPreview = ContentShapeKinds(rawValue: 1 << 2)
    public static let hoverEffect = ContentShapeKinds(rawValue: 1 << 3)
    public static let focusEffect = ContentShapeKinds(rawValue: 1 << 4)
    public static let accessibility = ContentShapeKinds(rawValue: 1 << 5)
}

extension View {
    /// Compose hit-tests a view by its layout bounds, which is what a
    /// rectangular content shape asks for.
    nonisolated public func contentShape<S>(_ shape: S, eoFill: Bool = false) -> some View where S : Shape {
        return self
    }

    nonisolated public func contentShape<S>(_ kind: ContentShapeKinds, _ shape: S, eoFill: Bool = false) -> some View where S : Shape {
        return self
    }

    /// The view keeps the size its container proposes.
    nonisolated public func fixedSize(horizontal: Bool, vertical: Bool) -> some View {
        return self
    }

    nonisolated public func fixedSize() -> some View {
        return self
    }

    nonisolated public func layoutPriority(_ value: Double) -> some View {
        return self
    }

    /// Android has no pointer tooltips.
    nonisolated public func help(_ text: Text) -> some View {
        return self
    }

    nonisolated public func help(_ textKey: LocalizedStringKey) -> some View {
        return self
    }

    @_disfavoredOverload nonisolated public func help<S>(_ text: S) -> some View where S : StringProtocol {
        return self
    }
}
