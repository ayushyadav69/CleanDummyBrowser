//
//  ContentView.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import SwiftUI
import WebKit

struct ContentView: View {
    @StateObject private var webStore = WebViewStore()
    @State private var urlText = ""
    @State private var homeRestoreURL: URL? = nil
    @State private var isShowingHome: Bool = true
    
    var body: some View {
        VStack {
            HStack {
                TextField("Search or Enter Website",text: $urlText,onCommit: loadWebsite)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                    .keyboardType(.URL)
                
                Button("Go") {
                    loadWebsite()
                }
            }
            .padding()
            
            Divider()
            //Web Page
            if isShowingHome {
                HomeView(urlText: $urlText, onSubmit: loadWebsite)
            }
            else {
                WebView(webView: webStore.webView)
            }
            
            Divider()
            
            HStack {
                Button {
                    if webStore.canGoBack {
                        webStore.webView.goBack()
                    } else {
                        homeRestoreURL = webStore.webView.url
                        isShowingHome = true
                    }
                } label: {
                    Image(systemName: "chevron.left")
                }
                .disabled(isShowingHome)
                
                Spacer()
                
                Button {
                    webStore.webView.reload()
                } label: {
                    Image(systemName: "arrow.clockwise")
                }
                .disabled(isShowingHome)
                
                Spacer()
                
                Button {
                    if isShowingHome, let restoreURL = homeRestoreURL {
                        isShowingHome = false
                        webStore.webView.load(URLRequest(url: restoreURL))
                        homeRestoreURL = nil
                    } else {
                        webStore.webView.goForward()
                    }
                } label: {
                    Image(systemName: "chevron.right")
                }
                .disabled(
                    (!webStore.canGoForward) &&
                    !(isShowingHome && homeRestoreURL != nil)
                    )
            }
            .padding()
        }
        .onAppear {
            print("History Count:", HistoryManager.shared.fetchHistory().count)
        }
    }
    
    func loadWebsite() {
        guard !urlText.isEmpty else { return }
        
        var urlString = urlText
        
        //if user types google.com
        if !urlString.hasPrefix("http") {
            urlString = "https://" + urlString
        }
        
        guard let url = URL(string: urlString) else { return }
        
        if isShowingHome {
            homeRestoreURL = nil
            webStore.resetWebView()
            webStore.canGoForward = false
            webStore.canGoBack = false
        }
            isShowingHome = false
            webStore.webView.load(URLRequest(url: url))
    }
}

//#Preview {
//    ContentView()
//}
