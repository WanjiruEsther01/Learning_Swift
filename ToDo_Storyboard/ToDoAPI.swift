//
//  ToDoAPI.swift
//  ToDo_Storyboard
//
//  Created by Esther Wanjiru on 27/02/2026.
//

struct TodoAPI: Codable {
    let userId: Int
    let id: Int
    let title: String
    let completed: Bool
}
