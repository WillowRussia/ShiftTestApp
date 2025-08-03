//
//  MainView.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//


import UIKit

class MainView: UIView {
    let tableView = UITableView()
    let greetingButton = UIButton(type: .system)

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        backgroundColor = .systemBackground

        greetingButton.setTitle("Приветствие", for: .normal)
        greetingButton.backgroundColor = .systemGreen
        greetingButton.setTitleColor(.white, for: .normal)
        greetingButton.layer.cornerRadius = 8

        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")

        let stack = UIStackView(arrangedSubviews: [greetingButton, tableView])
        stack.axis = .vertical
        stack.spacing = 10
        stack.translatesAutoresizingMaskIntoConstraints = false

        addSubview(stack)
        NSLayoutConstraint.activate([
            greetingButton.heightAnchor.constraint(equalToConstant: 50),
            stack.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20)
        ])
    }
}
