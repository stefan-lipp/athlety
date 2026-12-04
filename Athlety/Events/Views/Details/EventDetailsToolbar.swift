//
//  EventDetailsToolbar.swift
//  Athlety
//
//  Created by Stefan Lipp on 20.09.26.
//

import SwiftUI

struct EventDetailsToolbar: ToolbarContent {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    let isSavedAsBookmark: Bool
    let onToggleBookmark: () -> Void

    var body: some ToolbarContent {
        #if os(macOS)
            ToolbarSpacer(.flexible)
        #endif
        ToolbarItem {
            Button(action: onToggleBookmark) {
                Label(bookmarkTitle, systemImage: "bookmark")
                    .symbolVariant(isSavedAsBookmark ? .fill : .none)
                    .foregroundStyle(isSavedAsBookmark ? .accent : .primary)
            }
            #if os(macOS)
            .help(bookmarkTitle)
            #endif
        }
        if horizontalSizeClass != .compact {
            ToolbarSpacer(.fixed)
            SettingsToolbarButton()
        }
    }

    private var bookmarkTitle: LocalizedStringKey {
        isSavedAsBookmark ? "Remove Bookmark" : "Save as Bookmark"
    }
}
