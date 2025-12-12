import UIKit

protocol LaunchScreenPresenterProtocol {
    func attachView(_ view: LaunchScreenViewProtocol)
    func viewDidLoad()
    func didFinishLaunch()
}

final class LaunchScreenPresenter: LaunchScreenPresenterProtocol {
    private weak var view: LaunchScreenViewProtocol?
    private let router: RouterProtocol
    
    init(router: RouterProtocol) {
        self.router = router
    }
    
    func attachView(_ view: any LaunchScreenViewProtocol) {
        self.view = view
    }
    
    func viewDidLoad() {
        DispatchQueue.main.async { [weak self] in
            self?.view?.startAnimation()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            self?.didFinishLaunch()
        }
    }
    
    func didFinishLaunch() {
        view?.stopAnimation()
        
        let hasPremium = UserDefaults.standard.getHasPremium()
        let isOnboardingFinished = UserDefaults.standard.getIsOnboardingFinished()
        
        if hasPremium {
            router.showMainScreen()
        } else if !isOnboardingFinished {
            router.showOnboardingScreen()
        } else {
            router.showMainScreen()
        }
    }
}
