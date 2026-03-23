//
//  TaskCell.swift
//  ToDo_Storyboard
//
//  Created by Esther Wanjiru on 16/02/2026.
//

import UIKit


protocol TaskCellDelegate: AnyObject {
    func didTapCheckmark(in cell: TaskCell)
    func didTapEdit(in cell: TaskCell)
}

class TaskCell: UITableViewCell {
    
    
    @IBOutlet weak var checkmark: UIButton!
    
    @IBOutlet weak var edit: UIButton!
    
    @IBOutlet weak var taskTitle: UILabel!
    
    @IBOutlet weak var taskDescription: UILabel!
    
    
    @IBOutlet weak var deadline: UILabel!
    weak var delegate: TaskCellDelegate?
    
    @IBAction func checkmarkTapped(_ sender: UIButton) {
        delegate?.didTapCheckmark(in: self)
    }
    
    @IBAction func editTapped(_ sender: UIButton) {
        delegate?.didTapEdit(in: self)
    }
    
}

