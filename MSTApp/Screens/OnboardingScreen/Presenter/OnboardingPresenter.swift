import UIKit

protocol OnboardingPresenterProtocol {
    func attachView(_ view: OnboardingViewProtocol)
    var slidesCount: Int { get }
    func viewDidLoad()
    func didSelectPage(_ index: Int)
    func continueButtonTapped()
}

final class OnboardingPresenter: OnboardingPresenterProtocol {
    private weak var view: OnboardingViewProtocol?
    private let router: RouterProtocol
    private let slides = OnboardingSlide.slides
    private var currentPage = 0
    
    var slidesCount: Int { slides.count }
    
    init(router: RouterProtocol) {
        self.router = router
    }
    
    func attachView(_ view: any OnboardingViewProtocol) {
        self.view = view
    }
    
    func viewDidLoad() {
        updateUI()
    }
    
    func didSelectPage(_ index: Int) {
        currentPage = index
        updateUI()
    }
        
    func continueButtonTapped() {
        if currentPage < slides.count - 1 {
            currentPage += 1
            view?.updateCurrentPage(currentPage)
            view?.scrollToPage(currentPage)
        } else {
            UserDefaults.standard.setIsOnboardingFinished(true)
            
            let hasPremium = UserDefaults.standard.getHasPremium()
            if hasPremium {
                router.showMainScreen()
            } else {
                router.showPaywallScreen()
            }
        }
    }

    private func updateUI() {
        view?.updateCurrentPage(currentPage)
    }
}
