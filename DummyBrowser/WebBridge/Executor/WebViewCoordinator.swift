//
//  WebViewCoordinator.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 21/01/26.
//

import Foundation
import WebKit

final class WebViewCoordinator: NSObject, WKScriptMessageHandler {
    
    let onAction: (WebAction) -> Void
    
    init(onAction: @escaping (WebAction) -> Void) {
        self.onAction = onAction
    }
    
    func userContentController(_ userContentController: WKUserContentController,didReceive message: WKScriptMessage) {
        guard message.name == "native", let action = WebAction(rawValue: message.body as? String ?? "") else { return }
        
        onAction(action)
    }
}
