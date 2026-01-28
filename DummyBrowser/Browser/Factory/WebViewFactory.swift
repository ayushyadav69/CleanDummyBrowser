//
//  WebViewFactory.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

import Foundation
import WebKit

enum WebViewFactory {

    static func make(coordinator: WKScriptMessageHandler) -> WKWebView {
        let contentController = WKUserContentController()

        // JS → Swift messages
        contentController.add(coordinator, name: "native")

        // Inject JS bridges
        contentController.addUserScript(
            WKUserScript(
                source: WebBridgeScripts.interaction,
                injectionTime: .atDocumentStart,
                forMainFrameOnly: true
            )
        )

        contentController.addUserScript(
            WKUserScript(
                source: WebBridgeScripts.darkMode,
                injectionTime: .atDocumentStart,
                forMainFrameOnly: true
            )
        )

        let configuration = WKWebViewConfiguration()
        configuration.userContentController = contentController

        return WKWebView(frame: .zero, configuration: configuration)
    }
}
