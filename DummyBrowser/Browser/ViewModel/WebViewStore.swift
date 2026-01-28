//
//  WebViewStore.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import WebKit
import SwiftUI

final class WebViewStore: NSObject, ObservableObject {

    let webView: WKWebView
    private let bridge: WebBridge
    private let historyRecorder: HistoryRecording
    private var lastRecordedURL: String?


    @Published private(set) var canGoBack = false
    @Published private(set) var canGoForward = false
    @Published private(set) var isDarkMode = false

    private var observers: [NSKeyValueObservation] = []

    init(webView: WKWebView,bridge: WebBridge,historyRecorder: HistoryRecording
) {
        self.webView = webView
        self.bridge = bridge
        self.historyRecorder = historyRecorder
        super.init()
        attach()
    }
    
    private func attach() {
        webView.navigationDelegate = self
        setupObservers()
    }

    private func setupObservers() {
        observers.removeAll()

        observers.append(
            webView.observe(\.canGoBack, options: [.new]) { [weak self] webView, _ in
                self?.canGoBack = webView.canGoBack
            }
        )

        observers.append(
            webView.observe(\.canGoForward, options: [.new]) { [weak self] webView, _ in
                self?.canGoForward = webView.canGoForward
            }
        )

        observers.append(
            webView.observe(\.url, options: [.new]) { [weak self] _, _ in
                self?.syncDarkMode()
            }
        )
    }
    
    func toggleDarkMode() {
        isDarkMode.toggle()
        syncDarkMode()
    }

    func syncDarkMode() {
        bridge.execute(.toggleDarkMode(isDarkMode))
    }
    
    func goBack() {
        webView.goBack()
    }

    func goForward() {
        webView.goForward()
    }

    func reload() {
        webView.reload()
    }

    func load(_ url: URL) {
        webView.load(URLRequest(url: url))
    }

    func loadAddress(_ text: String) {
        guard let url = URL(string: text.hasPrefix("http") ? text : "https://\(text)") else {
            return
        }
        load(url)
    }
    
    func handle(_ action: WebAction) {
        switch action {
        case .pageInteracted:
            recordCurrentPage()
            print("Page Interacted")

        case .requestDarkModeSync:
            syncDarkMode()
            print("Request Dark Mode")
        }
    }

}

extension WebViewStore: WKNavigationDelegate {

    func recordCurrentPage() {
        guard let url = webView.url?.absoluteString else { return }

        // ✅ Prevent immediate duplication
        guard lastRecordedURL != url else { return }

        historyRecorder.record(url: url,title: webView.title)
        lastRecordedURL = url
    }

    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        lastRecordedURL = nil 
        syncDarkMode()
    }

    func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
        syncDarkMode()
    }

}





