//
//  ContentView.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import SwiftUI

struct ContentView: View {

    let historyService: HistoryService & HistoryRecording

    @State private var session: BrowserSession?
    @State private var showHome = true

    // App-level navigation state (NOT WebKit)
    @State private var isInWebSession = false
    @State private var hasResumableSession = false

    var body: some View {
        if showHome {
            HomeView(
                onSearch: startNewSession,
                onForward: resumeSession,
                canGoForward: hasResumableSession,
                historyService: historyService
            )
        } else if let session {
            BrowserView(
                webStore: session.webStore,
                historyService: historyService,
                onExit: {
                    // Web → Home
                    isInWebSession = false
                    showHome = true
                }
            )
        }
    }

    // MARK: - Session control

    private func startNewSession(_ address: String) {
        session = BrowserSession(
            historyRecorder: historyService,
            coordinatorFactory: {
                WebViewCoordinator { action in
                    session?.webStore.handle(action)
                }
            }
        )

        session?.webStore.loadAddress(address)

        isInWebSession = true
        hasResumableSession = true
        showHome = false
    }

    private func resumeSession() {
        guard hasResumableSession else { return }
        isInWebSession = true
        showHome = false
    }
}


//#Preview {
//    ContentView()
//}
