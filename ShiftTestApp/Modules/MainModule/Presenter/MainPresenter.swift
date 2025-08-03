//
//  MainPresenter.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import UIKit

protocol MainPresenterProtocol: AnyObject {
    func viewDidLoadPresenter()
    func greetingButtonTapped()
    func numberOfProducts() -> Int
    func product(at index: Int) -> Product
}

class MainPresenter: MainPresenterProtocol {
    weak var view: MainViewController?
    private let apiService = APIService()
    private var products: [Product] = []
    private var userName: String = "Пользователь"

    init() {
        if let name = SessionManager.shared.getCachedName() {
            userName = name
        }
    }

    func viewDidLoadPresenter() {
        view?.showLoading(true)
        apiService.fetchProducts { [weak self] result in
            DispatchQueue.main.async {
                self?.view?.showLoading(false)
                switch result {
                case .success(let products):
                    self?.products = products
                    self?.view?.reloadData()
                case .failure(let error):
                    self?.view?.showError(error.localizedDescription)
                }
            }
        }
    }

    func greetingButtonTapped() {
        view?.showGreeting(name: userName)
    }

    func numberOfProducts() -> Int {
        products.count
    }

    func product(at index: Int) -> Product {
        products[index]
    }
}
