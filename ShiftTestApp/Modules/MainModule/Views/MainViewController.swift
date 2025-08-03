//
//  MainViewController.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//


import UIKit

class MainViewController: UIViewController {
    private let customView = MainView()
    private let presenter = MainPresenter()

    override func loadView() {
        view = customView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Главная"
        presenter.view = self

        customView.greetingButton.addTarget(self, action: #selector(greetingTapped), for: .touchUpInside)
        customView.tableView.delegate = self
        customView.tableView.dataSource = self

        presenter.viewDidLoadPresenter()
        customView.tableView.register(ProductTableViewCell.self, forCellReuseIdentifier: ProductTableViewCell.reuseIdentifier)
    }

    @objc private func greetingTapped() {
        presenter.greetingButtonTapped()
    }
}

extension MainViewController: MainPresenterProtocol {
    func viewDidLoadPresenter() {
        presenter.viewDidLoadPresenter()
    }

    func greetingButtonTapped() {
        presenter.greetingButtonTapped()
    }

    func numberOfProducts() -> Int {
        presenter.numberOfProducts()
    }

    func product(at index: Int) -> Product {
        presenter.product(at: index)
    }
}

extension MainViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        presenter.numberOfProducts()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ProductTableViewCell.reuseIdentifier, for: indexPath) as! ProductTableViewCell
        let product = presenter.product(at: indexPath.row)
        cell.configure(with: product)
        return cell
    }
}

extension MainViewController {
    func reloadData() {
        customView.tableView.reloadData()
    }

    func showError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(.init(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func showGreeting(name: String) {
        let alert = UIAlertController(
            title: "Добро пожаловать!",
            message: "Привет, \(name)!",
            preferredStyle: .alert
        )
        alert.addAction(.init(title: "Закрыть", style: .default))
        present(alert, animated: true)
    }

    func showLoading(_ show: Bool) {
        if show {
            let activity = UIActivityIndicatorView(style: .large)
            activity.startAnimating()
            navigationItem.rightBarButtonItem = UIBarButtonItem(customView: activity)
        } else {
            navigationItem.rightBarButtonItem = nil
        }
    }
}
