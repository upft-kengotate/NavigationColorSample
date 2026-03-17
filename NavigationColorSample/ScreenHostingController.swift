import SwiftUI

final class ScreenHostingController: UIViewController {
    private let destination: ScreenDestination
    private let hostingController: UIHostingController<ScreenView>

    init(destination: ScreenDestination) {
        self.destination = destination
        self.hostingController = UIHostingController(rootView: ScreenView(destination: destination))
        super.init(nibName: nil, bundle: nil)
        title = destination.title
    }

    @MainActor @preconcurrency required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        embedSwiftUIView()
        configureNavigationBarAppearance()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.tintColor = destination.navigationBarForegroundColor
    }

    private func embedSwiftUIView() {
        addChild(hostingController)
        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        hostingController.view.backgroundColor = .clear

        view.addSubview(hostingController.view)

        NSLayoutConstraint.activate([
            hostingController.view.topAnchor.constraint(equalTo: view.topAnchor),
            hostingController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hostingController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            hostingController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        hostingController.didMove(toParent: self)
    }

    private func configureNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = destination.navigationBarBackgroundColor
        appearance.titleTextAttributes = [.foregroundColor: destination.navigationBarForegroundColor]
        appearance.largeTitleTextAttributes = [.foregroundColor: destination.navigationBarForegroundColor]
        appearance.buttonAppearance.normal.titleTextAttributes = [.foregroundColor: destination.navigationBarForegroundColor]
        appearance.doneButtonAppearance.normal.titleTextAttributes = [.foregroundColor: destination.navigationBarForegroundColor]
        appearance.backButtonAppearance.normal.titleTextAttributes = [.foregroundColor: destination.navigationBarForegroundColor]

        navigationItem.standardAppearance = appearance
        navigationItem.scrollEdgeAppearance = appearance
        navigationItem.compactAppearance = appearance
    }
}
