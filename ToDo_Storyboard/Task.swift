//
//  Task.swift
//  ToDo_Storyboard
//
//  Created by Esther Wanjiru on 02/02/2026.
//

import Foundation

struct Task: Codable {
    var id = UUID()
    var title: String
    var description: String
    var isComplete: Bool
    var deadline: Date
    
    init(title: String, description: String, deadline: Date, isComplete: Bool = false) {
        self.title = title
        self.description = description
        self.isComplete = isComplete
        self.deadline = deadline
    }
    
    init(apiModel: TodoAPI) {
        self.id = UUID()
        self.title = apiModel.title
        self.description = "No description available"
        self.deadline = Date()
        self.isComplete = apiModel.completed
    }
    
}
