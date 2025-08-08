//
//  ViewController.swift
//  TodoApp
//
//  Created by DONGHYUN on 8/4/25.
//

import UIKit

struct Todo: Codable {  //userdefault에 저장하기 위해
    var title: String
    var isDone: Bool
    var isFavorite: Bool
    
}
// {title: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,itle: "운동하기", isDone: false, isFavorie: false,} 덩어리 별로 저장

class ViewController: UIViewController ,UITableViewDelegate, UITableViewDataSource, AddTodoDelegate, EditTodoDelegate{
   
   

    @IBOutlet var tableView: UITableView!
    
    var todos :[Todo] = [
        Todo(title:"운동하기", isDone: false, isFavorite: true ), // -> {title:"운동하기,isDone:false,isFavorite}
        Todo(title:"책 읽기", isDone: false, isFavorite: false ),
        Todo(title:"빨래하기", isDone: true, isFavorite: false ),
        Todo(title:"영화보기", isDone: false, isFavorite: true ),
        
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80
        tableView.dataSource = self
        tableView.delegate = self
        loadTodos() //앱이 껐다 켜졌을 때 불러오는 자리
        // Do any additional setup after loading the view.
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return todos.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let todo = todos[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "TodoCell") as! TodoTableViewCell
        cell.titleLabel.text = todo.title
        let doneImage = todo.isDone ? "checkmark.circle.fill" : "circle"
        let favImage = todo.isFavorite ? "star.fill": "star"
        cell.doneButton.setImage(UIImage(systemName:doneImage),for: .normal)
        cell.favoriteButton.setImage(UIImage(systemName:favImage),for: .normal)
        
        cell.toggleDone = { [weak self] in
            self?.todos[indexPath.row].isDone.toggle()
            self?.saveTodos()
            self?.animateCell(cell)
        }
        
        cell.toggleFavorite = { [weak self] in
            self?.todos[indexPath.row].isFavorite.toggle()
            self?.saveTodos()
            self?.animateCell(cell)
        }
        return cell

    }
    
    func animateCell(_ cell: UITableViewCell){
        UIView.animate(withDuration: 0.2, animations: {
            cell.contentView.alpha = 0.5
            
        }) { _ in
            UIView.animate(withDuration: 0.2){
                cell.contentView.alpha = 1.0
            }
        }
        tableView.reloadData()
    }
    
    
    func tableView(_ tableView:UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
            
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let editVC = storyboard.instantiateViewController(withIdentifier: "EditTodoViewController") as! EditTodoViewController
        editVC.originText = todos[indexPath.row].title
        editVC.index = indexPath.row
        editVC.delegate = self
        
        
        
        present(editVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            todos.remove(at: indexPath.row)
            saveTodos()
            tableView.deleteRows(at: [indexPath], with: .automatic)
        } 
    }

    func didAddNewTodo(_ todo: String) {
        todos.append(Todo(title: todo, isDone: false, isFavorite: false))
        saveTodos()
        tableView.reloadData()
        
    }
    
    func didEditTodo(text: String, at index: Int) {
        todos[index].title = text
        saveTodos()
        tableView.reloadData()
    }
    
    @IBAction func didTapAddTodo(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let addVC = storyboard.instantiateViewController(withIdentifier: "AddTodoViewController") as! AddTodoViewController
        addVC.delegate = self
            present(addVC, animated: true)
    }
    
    func saveTodos() {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(todos){
            UserDefaults.standard.set(encoded, forKey: "todoList")
        }
    }
    
    func loadTodos() {
        let decoder = JSONDecoder()
        if let savedData = UserDefaults.standard.data(forKey: "todoList"),
           let decoded = try? decoder.decode([Todo].self, from: savedData) {
            todos = decoded
        }
    }
    
}



