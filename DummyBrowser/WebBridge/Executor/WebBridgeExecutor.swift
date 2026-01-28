//
//  WebBridgeExecutor.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 27/01/26.
//

import Foundation
import WebKit

protocol WebBridge {
    func execute(_ command: WebCommand)
}

final class WebBridgeExecutor: WebBridge {
    private let webView: WKWebView

    init(webView: WKWebView) {
        self.webView = webView
    }

    func execute(_ command: WebCommand) {
        let js: String

        switch command {
        case .toggleDarkMode(let enabled):
            js = "window.NativeBridge.setDarkMode(\(enabled));"
        }

        webView.evaluateJavaScript(js, completionHandler: nil)
    }
}
