//
//  HistoryView.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 30/12/25.
//

import SwiftUI

struct HistoryView: View {

    @ObservedObject var viewModel: HistoryViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(viewModel.history) { item in
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title ?? "")
                        .font(.headline)

                    Text(item.url)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("History")
            .toolbar {

                // ⬅️ Close button (optional, if you had it before)
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                }

                // 🧹 Clear History (THIS is what you asked for)
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Clear") {
                        viewModel.clearHistory()
                    }
                    .disabled(viewModel.history.isEmpty)
                }
            }
        }
    }
}



//#Preview {
//    HistoryView()
//}
