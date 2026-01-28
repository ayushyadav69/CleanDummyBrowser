//
//  BrowserView.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

import SwiftUI

struct BrowserView: View {

    @ObservedObject var webStore: WebViewStore
    let historyService: HistoryService
    let onExit: () -> Void

    @State private var showHistory = false

    var body: some View {
        VStack(spacing: 0) {

            HomeBar(
                onReload: webStore.reload,
                onLoadAddress: webStore.loadAddress,
                currentURL: webStore.webView.url?.absoluteString
            )

            WebView(webView: webStore.webView)
        }
        .toolbar {
            ToolbarItemGroup(placement: .bottomBar) {

                Button {
                    if webStore.canGoBack {
                        webStore.goBack()
                    } else {
                        onExit()   // Web → Home (APP STATE)
                    }
                } label: {
                    Image(systemName: "chevron.left")
                }

                Button {
                    webStore.goForward()
                } label: {
                    Image(systemName: "chevron.right")
                }
                .disabled(!webStore.canGoForward)

                Spacer()

                Button {
                    showHistory = true
                } label: {
                    Image(systemName: "clock")
                }

                Spacer()

                Button {
                    webStore.toggleDarkMode()
                } label: {
                    Image(systemName: webStore.isDarkMode ? "moon.fill" : "moon")
                }
            }
        }
        .sheet(isPresented: $showHistory) {
            HistoryView(viewModel: HistoryViewModel(historyService: historyService))
        }
    }
}


