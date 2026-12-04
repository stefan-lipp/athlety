//
//  EventWebView.swift
//  Athlety
//
//  Created by Stefan Lipp on 16.10.26.
//

import SwiftUI
import WebKit

struct EventWebView: View {
    let name: String
    let url: URL

    var body: some View {
        WebView(url: url)
            .navigationTitle(name)
            .toolbar {
                #if os(macOS)
                    ToolbarSpacer(.flexible)
                #endif
                ToolbarItem {
                    ShareLink(item: url, subject: Text(name))
                    #if os(macOS)
                        .help("Share")
                    #endif
                }
            }
    }
}

#Preview {
    NavigationStack {
        EventWebView(name: "Ausschreibung", url: URL(string: "https://ladv.de/ausschreibung/datei/494050?file=true")!)
    }
}
