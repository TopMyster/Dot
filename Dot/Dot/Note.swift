//
//  Note.swift
//  Dot
//
//  Created by Toope Oladunjoye on 6/3/26.
//

import SwiftUI
import SwiftData

@Model
class Note: Identifiable {
    var id = UUID()
    var date: String
    var title: String
    var content: String
    
    init(id: UUID = UUID(), date: String = Date().formatted(date: .abbreviated, time: .shortened), title: String, content: String) {
        self.id = id
        self.date = date
        self.title = title
        self.content = content
    }
}
