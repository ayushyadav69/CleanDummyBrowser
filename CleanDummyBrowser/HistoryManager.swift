//
//  HistoryManager.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 30/12/25.
//

import RealmSwift

final class HistoryManager {
    static let shared = HistoryManager()
    private let realm: Realm
    
    private init() {
        realm = try! Realm()
    }
    
    func saveVisit(url: String, title: String?) {
        
        //Prevent immediate duplicate
        if let last = realm.objects(HistoryItem.self).sorted(byKeyPath: "visitedAt", ascending: false).first, last.url == url {
            return
        }
        
        let item = HistoryItem()
        item.url = url
        item.title = title
        item.visitedAt = Date()
        
        try? realm.write {
            realm.add(item)
        }
    }
    
    func fetchHistory() -> Results<HistoryItem> {
        realm.objects(HistoryItem.self).sorted(byKeyPath: "visitedAt", ascending: false)
    }
    
    func clearAll() {
        let items = realm.objects(HistoryItem.self)
        try? realm.write {
            realm.delete(items)
        }
    }
}
