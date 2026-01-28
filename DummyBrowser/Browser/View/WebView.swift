//
//  WebView.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {

    let webView: WKWebView

    func makeUIView(context: Context) -> WKWebView {
        webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        // No-op
    }
}


//#Preview {
//    WebView()
//}
