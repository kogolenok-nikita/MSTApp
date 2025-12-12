import UIKit

protocol PaywallPresenterProtocol {
    var selectedPlan: SubscriptionPlan { get set }
    func attachView(_ view: PaywallViewProtocol)
    func viewDidLoad()
    func monthlySelected()
    func yearlySelected()
    func continueButtonTapped()
}

final class PaywallPresenter: PaywallPresenterProtocol {
    private weak var view: PaywallViewProtocol?
    private let router: RouterProtocol
    var selectedPlan: SubscriptionPlan = .monthly
    
    init(router: RouterProtocol) {
        self.router = router
    }
    
    func attachView(_ view: PaywallViewProtocol) {
        self.view = view
    }
    
    func viewDidLoad() {
    }
    
    func monthlySelected() {
        selectedPlan = .monthly
        view?.updatePriceLabel(plan: .monthly)
    }
    
    func yearlySelected() {
        selectedPlan = .yearly
        view?.updatePriceLabel(plan: .yearly)
    }
        
    func continueButtonTapped() {
        UserDefaults.standard.setHasPremium(true)
        (view as? PaywallViewController)?.dismiss(animated: true)
        router.showMainScreen()
    }
}
