//
//  RealmHistoryService.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

import Foundation
import Combine
import RealmSwift

protocol HistoryRecording {
    func record(url: String, title: String?)
}

final class RealmHistoryService: HistoryRecording, HistoryService {

    // MARK: - Public API (HistoryService)

    var historyPublisher: AnyPublisher<[HistoryEntry], Never> {
        subject.eraseToAnyPublisher()
    }

    func clearAll() {
        let items = realm.objects(HistoryItem.self)
        try? realm.write {
            realm.delete(items)
        }
    }

    // MARK: - Public API (HistoryRecording)

    func record(url: String, title: String?) {
        let item = HistoryItem()
        item.url = url
        item.title = title
        item.visitedAt = Date()

        try? realm.write {
            realm.add(item)
        }
    }

    // MARK: - Private

    private let realm: Realm
    private let subject = CurrentValueSubject<[HistoryEntry], Never>([])
    private var token: NotificationToken?

    // MARK: - Init / Deinit

    init(realm: Realm = try! Realm()) {
        self.realm = realm
        observeHistory()
    }

    deinit {
        token?.invalidate()
    }
}

private extension RealmHistoryService {

    func observeHistory() {
        let results = realm.objects(HistoryItem.self)
            .sorted(byKeyPath: "visitedAt", ascending: false)

        token = results.observe { [weak self] _ in
            guard let self else { return }
            self.subject.send(self.map(results))
        }

        // Initial emit
        subject.send(map(results))
    }

    func map(_ results: Results<HistoryItem>) -> [HistoryEntry] {
        results.map {
            HistoryEntry(
                id: $0.id.stringValue,
                url: $0.url,
                title: $0.title,
                visitedAt: $0.visitedAt
            )
        }
    }
}

