//
//  ProductTableViewCell.swift
//  ShiftTestApp
//
//  Created by Илья Востров on 03.08.2025.
//

import UIKit

class ProductTableViewCell: UITableViewCell {
    static let reuseIdentifier = "ProductCell"

    private let productImageView = UIImageView()
    private let titleLabel = UILabel()
    private let priceLabel = UILabel()
    private let categoryLabel = UILabel()
    private let ratingLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        productImageView.contentMode = .scaleAspectFit
        productImageView.backgroundColor = .systemGray5
        productImageView.layer.cornerRadius = 8
        productImageView.clipsToBounds = true

        titleLabel.font = .systemFont(ofSize: 16, weight: .medium)
        titleLabel.numberOfLines = 2

        priceLabel.font = .systemFont(ofSize: 16, weight: .bold)
        priceLabel.textColor = .systemGreen

        categoryLabel.font = .systemFont(ofSize: 13, weight: .regular)
        categoryLabel.textColor = .systemGray

        ratingLabel.font = .systemFont(ofSize: 13, weight: .semibold)
        ratingLabel.textColor = .systemYellow

        let textStack = UIStackView(arrangedSubviews: [
            titleLabel,
            priceLabel,
            categoryLabel,
            ratingLabel
        ])
        textStack.axis = .vertical
        textStack.spacing = 4

        let stack = UIStackView(arrangedSubviews: [productImageView, textStack])
        stack.axis = .horizontal
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15),

            productImageView.widthAnchor.constraint(equalToConstant: 60),
            productImageView.heightAnchor.constraint(equalToConstant: 60)
        ])
    }

    func configure(with product: Product) {
        titleLabel.text = product.title
        priceLabel.text = "$\(String(format: "%.2f", product.price))"
        categoryLabel.text = product.category.capitalized

        if let url = URL(string: product.image) {
            productImageView.load(url: url)
        }
    }
}

extension UIImageView {
    func load(url: URL) {
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self?.image = image
                }
            }
        }
        task.resume()
    }
}
