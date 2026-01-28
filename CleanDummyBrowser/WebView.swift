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
    
    //Create UI View
    func makeUIView(context: Context) -> WKWebView {
        return webView
    }
    
    //update UI when SwiftUI state changes
    func updateUIView(_ uiView: WKWebView, context: Context) {
        
    }
}

//#Preview {
//    WebView()
//}
