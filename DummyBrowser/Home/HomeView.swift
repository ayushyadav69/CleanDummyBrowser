//
//  HomeView.swift
//  DummyBrowser
//
//  Created by Ayush Yadav on 22/12/25.
//

import SwiftUI

struct HomeView: View {

    @State private var text = ""
    @State private var showHistory = false

    let onSearch: (String) -> Void
    let onForward: () -> Void
    let canGoForward: Bool
    let historyService: HistoryService

    var body: some View {
        VStack(spacing: 28) {

            Spacer()

            TextField("Search or enter website", text: $text)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                .padding(.horizontal)
                .onSubmit {
                    guard !text.isEmpty else { return }
                    onSearch(text)   // NEW SESSION
                    text = ""
                }

            HStack(spacing: 40) {

                // Resume last page
                Button {
                    onForward()
                } label: {
                    Image(systemName: "chevron.right")
                        .font(.title2)
                }
                .disabled(!canGoForward)
                .opacity(canGoForward ? 1 : 0.4)

                // History
                Button {
                    showHistory = true
                } label: {
                    Image(systemName: "clock")
                        .font(.title2)
                }
            }

            Spacer()
        }
        .padding(.bottom, 40)
        .sheet(isPresented: $showHistory) {
            HistoryView(viewModel: HistoryViewModel(historyService: historyService))
        }
    }
}





//#Preview {
//    HomeView()
//}
