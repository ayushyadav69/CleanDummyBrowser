//
//  HistoryEntry.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

import Foundation

struct HistoryEntry: Identifiable, Equatable {
    let id: String
    let url: String
    let title: String?
    let visitedAt: Date
}
