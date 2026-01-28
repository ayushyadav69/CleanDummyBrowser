//
//  HistoryViewModel.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

import Combine
import Foundation

final class HistoryViewModel: ObservableObject {

    @Published private(set) var history: [HistoryEntry] = []

    private let historyService: HistoryService
//    private var cancellables = Set<AnyCancellable>()

    init(historyService: HistoryService) {
        self.historyService = historyService
        bind()
    }

    private func bind() {
        historyService.historyPublisher
            .receive(on: DispatchQueue.main)
            .assign(to: &$history)
    }

    func clearHistory() {
        historyService.clearAll()
    }
}
