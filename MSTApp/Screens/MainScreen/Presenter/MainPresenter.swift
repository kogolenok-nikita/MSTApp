import UIKit

protocol MainPresenterProtocol: AnyObject {
    func attachView(_ view: MainViewProtocol)
    func viewDidLoad()
    func numberOfRows() -> Int
    func item(at index: Int) -> MainModel
}

final class MainPresenter: MainPresenterProtocol {
    private weak var view: MainViewProtocol?
    private let router: RouterProtocol
    private let network: NetworkServiceProtocol
    private var mainItems: [MainModel] = []
    
    init(router: RouterProtocol, network: NetworkServiceProtocol) {
        self.router = router
        self.network = network
    }
    
    func attachView(_ view: MainViewProtocol) {
        self.view = view
    }
    
    func viewDidLoad() {
        fetchMeals()
    }
    
    func numberOfRows() -> Int {
        return mainItems.count
    }
    
    func item(at index: Int) -> MainModel {
        return mainItems[index]
    }
    
    private func fetchMeals() {
        view?.setLoading(true)
        let ep = MenuAPI.italian()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            guard let self else { return }
            self.network.request(ep) { [weak self] (result: Result<FilterMealsResponse, NetworkError>) in
                guard let self else { return }
                switch result {
                case .success(let resp):
                    self.mainItems = resp.meals.map {
                        MainModel(
                            imageURL: $0.strMealThumb,
                            title: $0.strMeal,
                            detail: "Italian dish id: \($0.idMeal)"
                        )
                    }
                    self.view?.reload()
                    self.view?.setLoading(false)
                case .failure(let err):
                    self.view?.showError(err.userMessage)
                    self.view?.setLoading(false)
                }
            }
        }
    }
}
