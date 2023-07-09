//
//  AddNewTaskViewController.swift
//  ToDoList
//
//  Created by Danyil Vysochanskyi on 08.07.2023.
//

import UIKit

class AddNewTaskViewController: UIViewController {
    
    var delegater: AddTaskDelegate?
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var nameTextField: UITextField = {
        let name = UITextField()
        name.layer.shadowOpacity = 0.2
        name.layer.shadowRadius = 0.4
        name.layer.shadowColor = UIColor.black.cgColor
        name.borderStyle = .roundedRect
        name.translatesAutoresizingMaskIntoConstraints = false
        return name
    }()
    
//    private let descriptionLabel: UILabel = {
//        let label = UILabel()
//        label.font = .systemFont(ofSize: 18)
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()
    
    private var descriptionTextField: UITextField = {
        let description = UITextField()
        description.layer.shadowOpacity = 0.2
        description.layer.shadowRadius = 0.4
        description.layer.shadowColor = UIColor.black.cgColor
        description.borderStyle = .roundedRect
        description.translatesAutoresizingMaskIntoConstraints = false
        return description
    }()
    
    private let addButton: UIButton = {
        let button = UIButton()
        button.setTitle("Save", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.backgroundColor = .systemGray4
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        navigationItem.title = "Add New Task"
        
        view.addSubview(nameLabel)
        view.addSubview(nameTextField)
//        view.addSubview(descriptionLabel)
        view.addSubview(descriptionTextField)
        view.addSubview(addButton)
        
        addButton.addTarget(self, action: #selector(saveTask), for: .touchUpInside)
        
        nameLabel.text = "Task"
        nameTextField.placeholder = "Name"
        descriptionTextField.placeholder = "Description"
//        descriptionLabel.text = "Description"
        nameTextField.becomeFirstResponder()
        
        nameTextField.delegate = self
        descriptionTextField.delegate = self
        
        setConstrains()
    }
    
    private func setConstrains() {
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 150),
            nameLabel.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 28),
            nameLabel.widthAnchor.constraint(equalToConstant: 100),
            
            nameTextField.topAnchor.constraint(equalTo: self.nameLabel.bottomAnchor, constant: 10),
            nameTextField.leadingAnchor.constraint(equalTo: self.nameLabel.leadingAnchor, constant: 0),
            nameTextField.widthAnchor.constraint(equalToConstant: 200),
            
//            descriptionLabel.topAnchor.constraint(equalTo: self.nameTextField.bottomAnchor, constant: 50),
//            descriptionLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor, constant: 0),
//            descriptionLabel.widthAnchor.constraint(equalToConstant: 100),
            
            descriptionTextField.topAnchor.constraint(equalTo: self.nameTextField.bottomAnchor, constant: 10),
            descriptionTextField.leadingAnchor.constraint(equalTo: self.nameLabel.leadingAnchor, constant: 0),
            descriptionTextField.widthAnchor.constraint(equalToConstant: 200),
            
            addButton.topAnchor.constraint(equalTo: self.descriptionTextField.bottomAnchor, constant: 100),
            addButton.centerXAnchor.constraint(equalTo: self.view.centerXAnchor, constant: 0),
            addButton.widthAnchor.constraint(equalToConstant: 200)
        ])
    }
    
    @objc private func saveTask() {
        guard let name = self.nameTextField.text, self.nameTextField.hasText else { return }
        guard let description = self.descriptionTextField.text, self.descriptionTextField.hasText else { return }
        
        let task = Task(name: name, description: description)
        
        delegater?.addTask(task: task)
    }

}

extension AddNewTaskViewController: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameTextField {
            descriptionTextField.becomeFirstResponder() // Переход к textField2
        } else if textField == descriptionTextField {
            textField.resignFirstResponder() // Закрытие клавиатуры после ввода в textField2
        }
        return true
    }

}
