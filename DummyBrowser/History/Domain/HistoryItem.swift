//
//  HistoryItem.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 30/12/25.
//

import RealmSwift

class HistoryItem: Object, Identifiable {
    @Persisted(primaryKey: true) var id: ObjectId
    @Persisted var url: String
    @Persisted var title: String?
    @Persisted var visitedAt: Date
}
