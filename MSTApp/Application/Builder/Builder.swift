import UIKit

protocol BuilderProtocol {
    func createLaunchScreen(router: RouterProtocol) -> UIViewController
    func createOnboardingScreen(router: RouterProtocol) -> UIViewController
    func createPaywallScreen(router: RouterProtocol) -> UIViewController
    func createMainScreen(router: RouterProtocol) -> UIViewController
}

final class Builder: BuilderProtocol {
    func createLaunchScreen(router: RouterProtocol) -> UIViewController {
        let presenter = LaunchScreenPresenter(router: router)
        let view = LaunchScreenViewController(presenter: presenter)
        return view
    }
    
    func createOnboardingScreen(router: RouterProtocol) -> UIViewController {
        let presenter = OnboardingPresenter(router: router)
        let view = OnboardingViewController(presenter: presenter)
        return view
    }
    
    func createPaywallScreen(router: any RouterProtocol) -> UIViewController {
        let presenter = PaywallPresenter(router: router)
        let view = PaywallViewController(presenter: presenter)
        return view
    }
    
    func createMainScreen(router:  RouterProtocol) -> UIViewController {
        guard let baseURL = URL(string: "https://www.themealdb.com") else {
            assertionFailure("Invalid base URL")
            return UIViewController()
        }
        
        let network = NetworkService(baseURL: baseURL)
        let presenter = MainPresenter(router: router, network: network)
        let view = MainViewController(presenter: presenter)
        return view
    }
}
