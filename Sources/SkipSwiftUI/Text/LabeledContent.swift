// Copyright 2025–2026 Skip
// SPDX-License-Identifier: MPL-2.0
import Foundation
import SkipFuse
import SkipUI

// SwiftUI's own type constrains only its `View` conformance. Bridging needs
// the conformance unconditionally, so the parameters are views here.
public struct LabeledContent<Label, Content> where Label : View, Content : View {
    private let label: Label
    private let content: Content
}

extension LabeledContent : View {
    nonisolated public init(@ViewBuilder content: () -> Content, @ViewBuilder label: () -> Label) {
        self.label = label()
        self.content = content()
    }

    public typealias Body = Never
}

extension LabeledContent : SkipUIBridging {
    public var Java_view: any SkipUI.View {
        // SkipUI has no labeled content of its own. A row: the label leading and
        // the content trailing in the secondary colour, as a form row shows it on iOS.
        return HStack(spacing: 8) {
            label
            Spacer(minLength: 8)
            content.foregroundStyle(Color.secondary)
        }.Java_viewOrEmpty
    }
}

extension LabeledContent where Label == Text, Content : View {
    public init(_ titleKey: LocalizedStringKey, @ViewBuilder content: () -> Content) {
        self.label = Text(titleKey)
        self.content = content()
    }

    @_disfavoredOverload public init(_ titleResource: AndroidLocalizedStringResource, @ViewBuilder content: () -> Content) {
        self.label = Text(titleResource)
        self.content = content()
    }

    @_disfavoredOverload public init<S>(_ title: S, @ViewBuilder content: () -> Content) where S : StringProtocol {
        self.label = Text(title)
        self.content = content()
    }
}

extension LabeledContent where Label == Text, Content == Text {
    public init<S>(_ titleKey: LocalizedStringKey, value: S) where S : StringProtocol {
        self.label = Text(titleKey)
        self.content = Text(value)
    }

    @_disfavoredOverload public init<S>(_ titleResource: AndroidLocalizedStringResource, value: S) where S : StringProtocol {
        self.label = Text(titleResource)
        self.content = Text(value)
    }

    @_disfavoredOverload public init<S1, S2>(_ title: S1, value: S2) where S1 : StringProtocol, S2 : StringProtocol {
        self.label = Text(title)
        self.content = Text(value)
    }

    @available(*, unavailable)
    public init<F>(_ titleKey: LocalizedStringKey, value: F.FormatInput, format: F) where F : FormatStyle, F.FormatInput : Equatable, F.FormatOutput == String {
        fatalError()
    }

    @available(*, unavailable)
    @_disfavoredOverload public init<F>(_ titleResource: AndroidLocalizedStringResource, value: F.FormatInput, format: F) where F : FormatStyle, F.FormatInput : Equatable, F.FormatOutput == String {
        fatalError()
    }

    @available(*, unavailable)
    @_disfavoredOverload public init<S, F>(_ title: S, value: F.FormatInput, format: F) where S : StringProtocol, F : FormatStyle, F.FormatInput : Equatable, F.FormatOutput == String {
        fatalError()
    }
}

extension LabeledContent where Label == LabeledContentStyleConfiguration.Label, Content == LabeledContentStyleConfiguration.Content {
    @available(*, unavailable)
    public init(_ configuration: LabeledContentStyleConfiguration) {
        fatalError()
    }
}

@MainActor @preconcurrency public protocol LabeledContentStyle {
    associatedtype Body : View

    @ViewBuilder @MainActor @preconcurrency func makeBody(configuration: Self.Configuration) -> Self.Body

    typealias Configuration = LabeledContentStyleConfiguration
}

public struct AutomaticLabeledContentStyle : LabeledContentStyle {
    public init() {
    }

    @MainActor @preconcurrency public func makeBody(configuration: AutomaticLabeledContentStyle.Configuration) -> some View {
        stubView()
    }
}

extension LabeledContentStyle where Self == AutomaticLabeledContentStyle {
    @MainActor @preconcurrency public static var automatic: AutomaticLabeledContentStyle {
        return AutomaticLabeledContentStyle()
    }
}

public struct LabeledContentStyleConfiguration {
    public struct Label : View {
        public typealias Body = Never
    }

    public struct Content : View {
        public typealias Body = Never
    }

    public let label = LabeledContentStyleConfiguration.Label()
    public let content = LabeledContentStyleConfiguration.Content()
}

extension View {
    @available(*, unavailable)
    nonisolated public func labeledContentStyle<S>(_ style: S) -> some View where S : LabeledContentStyle {
        stubView()
    }
}
