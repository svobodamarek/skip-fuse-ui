// Copyright 2025–2026 Skip
// SPDX-License-Identifier: MPL-2.0
import SkipUI

extension View {
    /* @inlinable */ nonisolated public func contextMenu<MenuItems>(@ViewBuilder menuItems: () -> MenuItems) -> some View where MenuItems : View {
        let menuItems = menuItems()
        return ModifierView(target: self) {
            // The items cross the bridge when the menu opens, not each time the
            // view that carries the menu is built.
            $0.Java_viewOrEmpty.lazyContextMenu(bridgedMenuItems: { menuItems.Java_viewOrEmpty })
        }
    }

    /* @inlinable */ nonisolated public func contextMenu<MenuItems, Preview>(@ViewBuilder menuItems: () -> MenuItems, @ViewBuilder preview: () -> Preview) -> some View where MenuItems : View, Preview : View {
        let menuItems = menuItems()
        let preview = preview()
        return ModifierView(target: self) {
            $0.Java_viewOrEmpty.contextMenu(bridgedMenuItems: menuItems.Java_viewOrEmpty, bridgedPreview: preview.Java_viewOrEmpty)
        }
    }
}
