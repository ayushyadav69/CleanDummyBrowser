//
//  HomeView.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import SwiftUI

struct HomeView: View {
    @Binding var urlText: String
    let onSubmit: () -> Void
    var body: some View {
        VStack(spacing: 20) {
                    Spacer()

                    Image(systemName: "globe")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)

                    Text("Welcome")
                        .font(.largeTitle)
                        .fontWeight(.semibold)

                    Text("Search or enter a website")
                        .foregroundColor(.secondary)

                    TextField("Enter website",
                              text: $urlText,
                              onCommit: onSubmit)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .autocapitalization(.none)
                        .keyboardType(.URL)
                        .padding(.horizontal)

                    Button("Go") {
                        onSubmit()
                    }
                    .padding(.top, 8)

                    Spacer()
                }
    }
}

//#Preview {
//    HomeView()
//}
