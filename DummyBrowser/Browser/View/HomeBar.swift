//
//  HomeBar.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

import SwiftUI

struct HomeBar: View {

    let onReload: () -> Void
    let onLoadAddress: (String) -> Void
    let currentURL: String?

    @State private var addressText = ""

    var body: some View {
        HStack(spacing: 8) {

            TextField("Search or enter URL",text: $addressText)
            .textFieldStyle(.roundedBorder)
            .autocapitalization(.none)
            .disableAutocorrection(true)
            .onSubmit {
                onLoadAddress(addressText)
            }

            Button {
                onReload()
            } label: {
                Image(systemName: "arrow.clockwise")
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        .onAppear {
            addressText = currentURL ?? ""
        }
        .onChange(of: currentURL) { _, newValue in
            addressText = newValue ?? ""
        }
    }
}


