//
//  WebViewStore.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import WebKit
import SwiftUI

class WebViewStore: NSObject, ObservableObject, WKNavigationDelegate {
    @Published var canGoBack = false
    @Published var canGoForward = false
    
    @Published var webView: WKWebView
    
    private var observers: [NSKeyValueObservation] = []
    
    override init() {
        let view = WKWebView()
        self.webView = view
        super.init()
        setupWebView(view)
    }
    
    private func setupWebView(_ webView: WKWebView) {
        webView.navigationDelegate = self
        
        observers.removeAll()
        
        observers.append (
            webView.observe(\.canGoBack, options: [.new]) { [weak self] webView, _ in
                DispatchQueue.main.async {
                    self?.canGoBack = webView.canGoBack
                }
            }
        )
        observers.append (
            webView.observe(\.canGoForward, options: [.new]) { [weak self] webView, _ in
                DispatchQueue.main.async {
                    self?.canGoForward = webView.canGoForward
                }
            }
        )
    }
    
    func resetWebView() {
        let newWebView = WKWebView()
        setupWebView(newWebView)
        webView = newWebView
    }
}
extension WebViewStore {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if let url = webView.url?.absoluteString {
            HistoryManager.shared.saveVisit(url: url, title: webView.title)
        }
    }
}

