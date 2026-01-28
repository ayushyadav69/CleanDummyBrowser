//
//  WebBridgeScripts.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 27/01/26.
//

import Foundation

enum WebBridgeScripts {

    static let interaction = """
    document.addEventListener(
      "click",
      function () {
        window.webkit.messageHandlers.native.postMessage("pageInteracted");
      },
      true
    );
    """

    static let darkMode = """
    (function () {
      if (window.NativeBridge) return;

      window.NativeBridge = {
        setDarkMode: function (enabled) {
          let style = document.getElementById("native-dark-mode");
          if (enabled) {
            if (!style) {
              style = document.createElement("style");
              style.id = "native-dark-mode";
              style.innerHTML = `
                html {
                  background-color: #121212 !important;
                  filter: invert(1) hue-rotate(180deg);
                }
                img, video, iframe {
                  filter: invert(1) hue-rotate(180deg);
                }
              `;
              document.head.appendChild(style);
            }
          } else {
            if (style) style.remove();
          }
        }
      };

      window.addEventListener("pageshow", function () {
        if (window.webkit && window.webkit.messageHandlers.native) {
          window.webkit.messageHandlers.native.postMessage("requestDarkModeSync");
        }
      });
    })();
    """
}
