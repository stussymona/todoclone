//
//  TaskListTableViewCell.swift
//  ToDoList
//
//  Created by Danyil Vysochanskyi on 08.07.2023.
//

import UIKit

class TaskListTableViewCell: UITableViewCell {
    
    static let identifier: String = "cell identifier"
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let viewCell: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        view.layer.cornerRadius = 8
        view.layer.shadowOpacity = 0.2
        view.layer.shadowRadius = 0.2
        view.layer.shadowColor = UIColor.black.cgColor
        return view
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = .clear
        contentView.addSubview(viewCell)
        viewCell.addSubview(nameLabel)
//        viewCell.addSubview(descriptionLabel)
        
        setConstrains()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setConstrains() {
        NSLayoutConstraint.activate([
            viewCell.topAnchor.constraint(equalTo: self.contentView.topAnchor, constant: 5),
            viewCell.leadingAnchor.constraint(equalTo: self.contentView.leadingAnchor, constant: 10),
            viewCell.trailingAnchor.constraint(equalTo: self.contentView.trailingAnchor, constant: -10),
            viewCell.bottomAnchor.constraint(equalTo: self.contentView.bottomAnchor, constant: -5),
            
            nameLabel.topAnchor.constraint(equalTo: viewCell.topAnchor, constant: 10),
            nameLabel.leadingAnchor.constraint(equalTo: viewCell.leadingAnchor, constant: 10),
            nameLabel.trailingAnchor.constraint(equalTo: viewCell.trailingAnchor, constant: -8),
        
//            descriptionLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 5),
//            descriptionLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
//            descriptionLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor)
        ])
    }
    
    func configure(name: String, description: String) {
        self.nameLabel.text = name
        self.descriptionLabel.text = description
    }
    
    override func prepareForReuse() {
        nameLabel.text = nil
        descriptionLabel.text = nil
    }
}
