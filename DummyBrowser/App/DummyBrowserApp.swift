//
//  DummyBrowserApp.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import SwiftUI

@main
struct DummyBrowserApp: App {

    var body: some Scene {
        WindowGroup {

            // MARK: - Persistence (shared across sessions)
            // One history service for the whole app
            let historyService = RealmHistoryService()

            // MARK: - Root View
            ContentView(historyService: historyService)
        }
    }
}




