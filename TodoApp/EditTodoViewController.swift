//
//  EditTodoViewController.swift
//  TodoApp
//
//  Created by DONGHYUN on 8/5/25.
//

import UIKit

protocol EditTodoDelegate: AnyObject {
    func didEditTodo(text: String, at index: Int)
}


class EditTodoViewController: UIViewController {
    @IBOutlet var textField: UITextField!
    var originText: String?
    var index: Int?
    weak var delegate: EditTodoDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        textField.text = originText
        
        
    }
    
    @IBAction func didTapUpdate(_ sender: Any) {
        
        guard let newText = textField.text, !newText.isEmpty,
              let index = index else {return}
        delegate?.didEditTodo(text: newText, at: index)
        dismiss(animated: true)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

