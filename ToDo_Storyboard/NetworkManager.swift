//
//  NetworkManager.swift
//  ToDo_Storyboard
//
//  Created by Esther Wanjiru on 27/02/2026.
//

import Foundation

class NetworkManager {

    static let shared = NetworkManager()
    private init() {}

    func fetchTodos(completion: @escaping ([TodoAPI]?) -> Void) {

        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos")
        else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in

            if let error = error {
                print("Network Error:", error)
                completion(nil)
                return
            }

            guard let data = data else {
                completion(nil)
                return
            }

            do {
                let todos = try JSONDecoder().decode([TodoAPI].self, from: data)
                completion(todos)
            } catch {
                print("Decoding Error:", error)
                completion(nil)
            }
        }

        task.resume()
    }
}
