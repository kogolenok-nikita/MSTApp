import UIKit

protocol PaywallViewProtocol: AnyObject {
    func showLoading()
    func hideLoading()
    func updatePriceLabel(plan: SubscriptionPlan)
    func showPurchaseSuccess()
    func showPurchaseError(_ message: String)
    func dismissPaywall()
}

final class PaywallViewController: UIViewController {
    
    // MARK: - Variable
    private let presenter: PaywallPresenterProtocol
    
    // MARK: - GUI Variable
    private let titleLbl = UILabel()
    private let subtitleLbl = UILabel()
    private let monthlyButton = UIButton(type: .custom)
    private let yearlyButton = UIButton(type: .custom)
    private let continueButton = UIButton(type: .system)
    private let loadingIndicator = UIActivityIndicatorView(style: .large)
    
    // MARK: - Init
    init(presenter: PaywallPresenterProtocol) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
        presenter.attachView(self)
        modalPresentationStyle = .overFullScreen
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - View LifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        presenter.viewDidLoad()
        presenter.monthlySelected()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        animateEntrance()
    }
    
    // MARK: - Methods
    private func setupView() {
        titleLbl.text = "Разблокируйте Premium"
        titleLbl.font = .systemFont(ofSize: 25, weight: .bold)
        titleLbl.textColor = .white
        titleLbl.textAlignment = .center
        titleLbl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLbl)
        
        subtitleLbl.text = "Полный доступ к функциям"
        subtitleLbl.font = .systemFont(ofSize: 20, weight: .bold)
        subtitleLbl.textColor = .white.withAlphaComponent(0.9)
        subtitleLbl.textAlignment = .center
        subtitleLbl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(subtitleLbl)
        
        monthlyButton.setTitle("199 / месяц", for: .normal)
        monthlyButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .semibold)
        monthlyButton.setTitleColor(.white, for: .normal)
        monthlyButton.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        monthlyButton.layer.cornerRadius = 16
        monthlyButton.layer.borderWidth = 1
        monthlyButton.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.5).cgColor
        monthlyButton.translatesAutoresizingMaskIntoConstraints = false
        monthlyButton.addTarget(self, action: #selector(monthlyTapped), for: .touchUpInside)
        view.addSubview(monthlyButton)
        
        yearlyButton.setTitle("999 / год", for: .normal)
        yearlyButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .semibold)
        yearlyButton.setTitleColor(.white, for: .normal)
        yearlyButton.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        yearlyButton.layer.cornerRadius = 16
        yearlyButton.layer.borderWidth = 1
        yearlyButton.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.5).cgColor
        yearlyButton.translatesAutoresizingMaskIntoConstraints = false
        yearlyButton.addTarget(self, action: #selector(yearlyTapped), for: .touchUpInside)
        view.addSubview(yearlyButton)
        
        continueButton.setTitle("Продолжить", for: .normal)
        continueButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        continueButton.backgroundColor = .white
        continueButton.setTitleColor(.systemPurple, for: .normal)
        continueButton.layer.cornerRadius = 16
        continueButton.translatesAutoresizingMaskIntoConstraints = false
        continueButton.addTarget(self, action: #selector(continueTapped), for: .touchUpInside)
        view.addSubview(continueButton)
        
        loadingIndicator.color = .systemPurple
        loadingIndicator.translatesAutoresizingMaskIntoConstraints = false
        loadingIndicator.hidesWhenStopped = true
        view.addSubview(loadingIndicator)
        
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60),
            titleLbl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            subtitleLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 12),
            subtitleLbl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            subtitleLbl.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 32),
            
            monthlyButton.topAnchor.constraint(equalTo: subtitleLbl.bottomAnchor, constant: 40),
            monthlyButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            monthlyButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            monthlyButton.heightAnchor.constraint(equalToConstant: 56),
            
            yearlyButton.topAnchor.constraint(equalTo: monthlyButton.bottomAnchor, constant: 20),
            yearlyButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            yearlyButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            yearlyButton.heightAnchor.constraint(equalToConstant: 56),
            
            continueButton.topAnchor.constraint(equalTo: yearlyButton.bottomAnchor, constant: 40),
            continueButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            continueButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            continueButton.heightAnchor.constraint(equalToConstant: 56),
            
            loadingIndicator.centerXAnchor.constraint(equalTo: continueButton.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: continueButton.centerYAnchor)
        ])
    }
    
    private func animateEntrance() {
        titleLbl.alpha = 0
        subtitleLbl.alpha = 0
        monthlyButton.alpha = 0
        yearlyButton.alpha = 0
        continueButton.alpha = 0
        
        UIView.animate(withDuration: 0.6, delay: 0.1, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: [], animations: {
            self.titleLbl.alpha = 1
        }, completion: nil)
        
        UIView.animate(withDuration: 0.6, delay: 0.3, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: [], animations: {
            self.subtitleLbl.alpha = 1
            self.monthlyButton.alpha = 1
            self.yearlyButton.alpha = 1
        }, completion: nil)
        
        UIView.animate(withDuration: 0.6, delay: 0.5, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: [], animations: {
            self.continueButton.alpha = 1
        })
    }
    
    // MARK: - Actions
    @objc private func monthlyTapped() {
        monthlyButton.backgroundColor = .systemBlue.withAlphaComponent(0.7)
        yearlyButton.backgroundColor = .systemGreen.withAlphaComponent(0.3)
        presenter.monthlySelected()
    }
    
    @objc private func yearlyTapped() {
        yearlyButton.backgroundColor = .systemGreen.withAlphaComponent(0.7)
        monthlyButton.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        presenter.yearlySelected()
    }
    
    @objc private func continueTapped() {
        presenter.continueButtonTapped()
    }
}

// MARK: - PaywallViewProtocol
extension PaywallViewController: PaywallViewProtocol {
    func updatePriceLabel(plan: SubscriptionPlan) {
        DispatchQueue.main.async { [weak self] in
            self?.monthlyButton.setTitle(SubscriptionPlan.monthly.title, for: .normal)
            self?.yearlyButton.setTitle(SubscriptionPlan.yearly.title, for: .normal)
        }
    }
    
    func showLoading() {
        continueButton.isEnabled = false
        continueButton.setTitle("Оплата...", for: .normal)
        loadingIndicator.startAnimating()
    }
    
    func hideLoading() {
        continueButton.isEnabled = true
        continueButton.setTitle("Продолжить", for: .normal)
        loadingIndicator.stopAnimating()
    }
    
    func showPurchaseSuccess() {
        let alert = UIAlertController(title: "Успех!", message: "Premium активирован!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Перейти", style: .default) { _ in
            self.dismiss(animated: true)
        })
        present(alert, animated: true)
    }
    
    func showPurchaseError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Повторить", style: .default))
        present(alert, animated: true)
    }
    
    func dismissPaywall() {
        dismiss(animated: true)
    }
}
