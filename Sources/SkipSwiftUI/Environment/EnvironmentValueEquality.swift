// Copyright 2026 Skip
// SPDX-License-Identifier: MPL-2.0
import SkipBridge

/// Preserve value equality or reference identity without reading object fields.
/// Functions and other uncomparable values deliberately receive no token.
func Java_environmentEquality<Value>(for value: Value) -> SwiftEquatable? {
    if let equatable = value as? any Equatable {
        return SwiftEquatable(equatable)
    }
    if Value.self is AnyObject.Type {
        return SwiftEquatable(ObjectIdentifier(value as AnyObject))
    }
    // An optional reference is the object it holds, or nothing. Without a token
    // an `Owner?` environment value counted as changed every time it was set.
    let mirror = Mirror(reflecting: value)
    if mirror.displayStyle == .optional {
        guard let wrapped = mirror.children.first?.value else {
            return SwiftEquatable(EnvironmentNoValue())
        }
        if type(of: wrapped) is AnyObject.Type {
            return SwiftEquatable(ObjectIdentifier(wrapped as AnyObject))
        }
    }
    return nil
}

/// The token of an optional environment value that holds nothing.
private struct EnvironmentNoValue: Equatable {
}
