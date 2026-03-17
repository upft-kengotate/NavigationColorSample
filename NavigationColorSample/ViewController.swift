//
//  ViewController.swift
//  NavigationColorSample
//
//  Created by Kengo Tate on 2026/03/16.
//

import UIKit

class ViewController: UIViewController {
    private let buttonStackView = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Base"
        view.backgroundColor = .systemBackground
        navigationItem.largeTitleDisplayMode = .always
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "bell.fill"),
            style: .plain,
            target: self,
            action: #selector(didTapNavigationButton)
        )
        navigationItem.leftBarButtonItem?.accessibilityLabel = "NavigationButton"
        navigationItem.leftBarButtonItem?.tintColor = .black

        configureLayout()
        configureButtons()
        configureNavigationBarAppearance()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.tintColor = .white
    }

    private func configureLayout() {
        buttonStackView.axis = .vertical
        buttonStackView.spacing = 16
        buttonStackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(buttonStackView)

        NSLayoutConstraint.activate([
            buttonStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            buttonStackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            buttonStackView.leadingAnchor.constraint(greaterThanOrEqualTo: view.layoutMarginsGuide.leadingAnchor),
            view.layoutMarginsGuide.trailingAnchor.constraint(greaterThanOrEqualTo: buttonStackView.trailingAnchor)
        ])
    }

    private func configureButtons() {
        ScreenDestination.allCases.forEach { destination in
            let button = UIButton(type: .system)
            var configuration = UIButton.Configuration.filled()
            configuration.title = "\(destination.title) へ Push"
            configuration.cornerStyle = .large
            configuration.baseBackgroundColor = destination.tintColor
            configuration.baseForegroundColor = .white
            configuration.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 20, bottom: 14, trailing: 20)
            button.configuration = configuration
            button.tag = destination.rawValue
            button.addTarget(self, action: #selector(didTapPushButton(_:)), for: .touchUpInside)
            buttonStackView.addArrangedSubview(button)
        }
    }

    private func configureNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .systemRed
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.buttonAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.doneButtonAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.backButtonAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.white]

        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
        navigationItem.compactAppearance = appearance
    }

    @objc
    private func didTapPushButton(_ sender: UIButton) {
        guard let destination = ScreenDestination(rawValue: sender.tag) else {
            return
        }

        let viewController = ScreenHostingController(destination: destination)
        navigationController?.pushViewController(viewController, animated: true)
    }

    @objc
    private func didTapNavigationButton() {
        let alert = UIAlertController(
            title: "NavigationButton",
            message: "Base 画面から Alert を表示しています。",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
