//
//  AddTodoViewController.swift
//  TodoApp
//
//  Created by DONGHYUN on 8/5/25.
//

import UIKit

protocol AddTodoDelegate: AnyObject {
    func didAddNewTodo(_ todo: String)
}

class AddTodoViewController: UIViewController {

    @IBOutlet var textField: UITextField!
    weak var delegate: AddTodoDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    @IBAction func didTapSave(_ sender: Any) {
        guard let text = textField.text,
        !text.isEmpty else{
            return
        }
        delegate?.didAddNewTodo(text)
        dismiss(animated: true)
    }

}
