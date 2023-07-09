//
//  ViewController.swift
//  ToDoList
//
//  Created by Danyil Vysochanskyi on 08.07.2023.
//

import UIKit

class HomeViewController: UIViewController {
    
    var tasks = [Task]()
    
    var taskList: UITableView = {
        let table = UITableView()
        table.translatesAutoresizingMaskIntoConstraints = false
        table.backgroundColor = .clear
        return table
    }()
    
    private let addTaskButton: UIButton = {
        let button = UIButton()
        button.setTitle("+ New Task", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .tintColor
        button.layer.cornerRadius = 25
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.title = "ToDo List"
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Edit", style: .plain, target: nil, action: nil)
        
        view.addSubview(taskList)
        view.addSubview(addTaskButton)
        
        addTaskButton.addTarget(self, action: #selector(goToAddViewController), for: .touchUpInside)
        
        setConstrains()
        setupTableView()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        taskList.rowHeight = UITableView.automaticDimension
        taskList.estimatedRowHeight = 100
    }
    
    private func setConstrains() {
        NSLayoutConstraint.activate([
            taskList.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 0),
            taskList.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 0),
            taskList.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: 0),
            taskList.heightAnchor.constraint(equalToConstant: 500),
        
            addTaskButton.topAnchor.constraint(equalTo: taskList.bottomAnchor, constant: 30),
            addTaskButton.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: -30),
            addTaskButton.widthAnchor.constraint(equalToConstant: 130),
            addTaskButton.heightAnchor.constraint(equalToConstant: 50)
            ])
    }
    
    private func setupTableView() {
        taskList.delegate = self
        taskList.dataSource = self
        taskList.register(TaskListTableViewCell.self, forCellReuseIdentifier: TaskListTableViewCell.identifier)
    }

    @objc private func goToAddViewController() {
        let addNewTaskViewController = AddNewTaskViewController()
        addNewTaskViewController.delegater = self
        self.present(UINavigationController(rootViewController: addNewTaskViewController), animated: true)
    }

}

extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: TaskListTableViewCell.identifier, for: indexPath) as? TaskListTableViewCell else { return UITableViewCell() }
        cell.sizeToFit()
        cell.layoutIfNeeded()
        cell.backgroundColor = .clear
        cell.configure(name: tasks[indexPath.row].name, description: tasks[indexPath.row].description)
        return cell
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
}

extension HomeViewController: AddTaskDelegate {
    func addTask(task: Task) {
        self.tasks.append(task)
        self.taskList.reloadData()
        self.dismiss(animated: true)
    }
}

