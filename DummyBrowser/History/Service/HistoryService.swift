//
//  HistoryService.swift
//  DummyBrowser
//
//  Created by Ayush yadav on 28/01/26.
//

import Foundation
import Combine

protocol HistoryService {
    var historyPublisher: AnyPublisher<[HistoryEntry], Never> { get }
    func clearAll()
}
