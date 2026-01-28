//
//  BrowserSession.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

final class BrowserSession {

    let webStore: WebViewStore

    init(historyRecorder: HistoryRecording,coordinatorFactory: () -> WebViewCoordinator) {
        let coordinator = coordinatorFactory()
        let webView = WebViewFactory.make(coordinator: coordinator)
        let bridge = WebBridgeExecutor(webView: webView)

        self.webStore = WebViewStore(webView: webView,bridge: bridge,historyRecorder: historyRecorder)
    }
}

