import UIKit
import Lottie

protocol LaunchScreenViewProtocol: AnyObject {
    func startAnimation()
    func stopAnimation()
    func showMainScreen()
}

final class LaunchScreenViewController: UIViewController {
    
    // MARK: - Variables
    var builder: Builder!
    private let presenter: LaunchScreenPresenterProtocol
    
    // MARK: - GUI Variable
    private let animationView = LottieAnimationView(name: "pizzaLoading")
    
    // MARK: - Init
    init(presenter: LaunchScreenPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
        presenter.attachView(self)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - View LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        presenter.viewDidLoad()
    }
    
    // MARK: - Method
    private func setupView() {
        animationView.translatesAutoresizingMaskIntoConstraints = false
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .loop
        view.addSubview(animationView)
        NSLayoutConstraint.activate([
            animationView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            animationView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            animationView.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, multiplier: 0.8),
            animationView.heightAnchor.constraint(lessThanOrEqualTo: view.heightAnchor, multiplier: 0.8),
        ])
    }
    
    func navigate() {
    }
}

// MARK: - LaunchScreenViewProtocol
extension LaunchScreenViewController: LaunchScreenViewProtocol {
    func startAnimation() {
        animationView.play()
    }
    
    func stopAnimation() {
        animationView.stop()
    }
    
    func showMainScreen() {}
}
