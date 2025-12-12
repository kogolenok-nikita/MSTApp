import UIKit

final class OnboardingCell: UICollectionViewCell {
    
    // MARK: - Variables
    static let identifier = "OnboardingCell"
    
    // MARK: - GUI Variables
    private let imageView = UIImageView()
    private let titleLbl = UILabel()
    
    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Methods
    private func setupView() {
        contentView.backgroundColor = .clear
        
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(imageView)
        
        titleLbl.font = .systemFont(ofSize: 20, weight: .bold)
        titleLbl.textColor = .label
        titleLbl.textAlignment = .center
        titleLbl.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(titleLbl)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 80),
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 0.4),
            imageView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.6),
            
            titleLbl.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 40),
            titleLbl.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
            titleLbl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),
        ])
    }
    
    func configure(with slide: OnboardingSlide) {
        imageView.image = UIImage(systemName: slide.iconName)
        titleLbl.text = slide.title
    }
}
