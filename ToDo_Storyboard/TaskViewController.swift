//
//  TaskViewController.swift
//  ToDo_Storyboard
//
//  Created by Esther Wanjiru on 30/01/2026.
//

import UIKit

class TaskViewController: UIViewController {
    
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var segmentedControl: UISegmentedControl!

    var tasks: [Task] = []
    
    var selectedTask: Task?
    var selectedTaskIndex: Int?
    

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self
        
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 120

        
        fetchTasksFromAPI()
    }
    
    func fetchTasksFromAPI() {
        
        NetworkManager.shared.fetchTodos { [weak self] apiTodos in
            
            guard let self = self,
                  let apiTodos = apiTodos else { return }
            
            let convertedTasks = apiTodos.map {
                Task(apiModel: $0)
            }
            
            DispatchQueue.main.async {
                self.tasks = convertedTasks
                self.tableView.reloadData()
            }
        }
    }

    @IBAction func segmentedControlChanged(_ sender: UISegmentedControl) {
        tableView.reloadData()
    }

    func filteredTasks() -> [Task] {
        switch segmentedControl.selectedSegmentIndex {
        case 1:
            return tasks.filter { $0.isComplete }
        case 2:
            return tasks.filter { !$0.isComplete }
        default:
            return tasks
        }
    }

    @IBAction func unwindToTaskList(_ segue: UIStoryboardSegue) {
        
        guard let sourceVC = segue.source as? TaskDetailViewController,
              let newTask = sourceVC.createdTask else {
            return
        }
        
        if let index = sourceVC.taskIndex {
            tasks[index] = newTask
        } else {
            
            tasks.append(newTask)
        }
        tableView.reloadData()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showTaskDetail" {
            let destination = segue.destination as! TaskDetailViewController
            destination.taskToEdit = selectedTask
            destination.taskIndex = selectedTaskIndex
            
            if let task = selectedTask {
                destination.title = "Editting \(task.title)"
            }
        }
    }
}

extension TaskViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return filteredTasks().count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "TaskCell",
            for: indexPath
        ) as! TaskCell

        let task = filteredTasks()[indexPath.row]

        cell.taskTitle.text = task.title
        //cell.taskDescription.text = task.description
        
        if task.description.isEmpty {
            cell.taskDescription.isHidden = true
        } else {
            cell.taskDescription.isHidden = false
            cell.taskDescription.text = task.description
        }
        

        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        cell.deadline.text = formatter.string(from: task.deadline)

        let imageName = task.isComplete ? "checkmark.circle.fill" : "checkmark.circle"
        cell.checkmark.setImage(UIImage(systemName: imageName), for: .normal)

        cell.delegate = self

        return cell
    }
}

extension TaskViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, completionHandler in
            guard let self = self else { return }
            let taskID = self.filteredTasks()[indexPath.row].id
            self.tasks.removeAll { $0.id == taskID }
            
            tableView.deleteRows(at: [indexPath], with: .automatic)
            completionHandler(true)
        }
        
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        configuration.performsFirstActionWithFullSwipe = true
        return configuration
    }
}


extension TaskViewController: TaskCellDelegate {
    
    // checkmark function
    func didTapCheckmark(in cell: TaskCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        let taskID = filteredTasks()[indexPath.row].id
        if let index = tasks.firstIndex(where: { $0.id == taskID }) {
            tasks[index].isComplete.toggle()
            tableView.reloadData()
        }
    }
    
    func didTapEdit(in cell: TaskCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        let task = filteredTasks()[indexPath.row]
        self.selectedTask = task
        selectedTaskIndex = tasks.firstIndex(where: { $0.id == task.id })
        performSegue(withIdentifier: "showTaskDetail", sender: self)
        tableView.reloadData()
    }
}
