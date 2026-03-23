//
//  TaskDetailViewController.swift
//  ToDo_Storyboard
//
//  Created by Esther Wanjiru on 16/02/2026.
//

import UIKit

class TaskDetailViewController: UIViewController {
    
    
    @IBOutlet weak var taskTitleTextField: UITextField!
    @IBOutlet weak var taskDescriptionTextView: UITextView!
    @IBOutlet weak var deadline: UIDatePicker!

    var createdTask: Task?
    
    var taskToEdit: Task?
    var taskIndex: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let task = taskToEdit {
            taskTitleTextField.text = task.title
            taskDescriptionTextView.text = task.description
            deadline.date = task.deadline
        }
    }

    
    @IBAction func submit(_ sender: UIButton) {
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let title = taskTitleTextField.text, !title.isEmpty else { return }
        let description = taskDescriptionTextView.text ?? ""
        let date = deadline.date
        
        if var task = taskToEdit {
            task.title = title
            task.description = description
            task.deadline = date
            createdTask = task
        }
        
        else {
            createdTask = Task(
                title: title,
                description: description,
                deadline: deadline.date
            )
        }
    }
}
