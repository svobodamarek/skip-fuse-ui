// Copyright 2025–2026 Skip
// SPDX-License-Identifier: MPL-2.0
import SkipUI

/// Content that Android builds when it first appears and when `token` changes,
/// and leaves as it is otherwise.
///
/// When a parent is built again it builds its children again. On Android a
/// child costs milliseconds, and a list that gains one row built every row on
/// screen again in one frame. `token` stands for everything the parent gives
/// the content (its data, the context it draws in). While it is equal the
/// content closure is not called and nothing is composed; state the content
/// reads itself is followed as always.
///
/// The content keeps the closures it was built with, as a reused list row does
/// on the Apple platforms.
///
/// `followsBuilderReads`: whether a change of state that the `content` closure
/// itself reads (a property of an observable model, a `@State` of the parent)
/// builds the content again although the token is equal. That is the default,
/// and what any other view does. A parent whose token stands for everything
/// the closure draws from passes `false`: a closure often reads state that
/// changes without changing what it builds (whether a command is available,
/// asked of a session that publishes on every change of a list), and followed,
/// that builds every retained view again each time. State the built views read
/// in their own bodies is followed either way.
public struct AndroidRetained<Token, Content> where Token : Hashable, Content : View {
    let token: Token
    let followsBuilderReads: Bool
    let content: () -> Content

    public init(token: Token, followsBuilderReads: Bool = true, @ViewBuilder content: @escaping () -> Content) {
        self.token = token
        self.followsBuilderReads = followsBuilderReads
        self.content = content
    }
}

extension AndroidRetained : View {
    public typealias Body = Never
}

extension AndroidRetained : SkipUIBridging {
    public var Java_view: any SkipUI.View {
        return SkipUI.RetainedView(bridgedToken: Int64(token.hashValue), followsBuilderReads: followsBuilderReads, bridgedContent: {
            content().Java_viewOrEmpty
        })
    }
}
