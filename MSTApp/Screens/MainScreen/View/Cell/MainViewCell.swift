import UIKit
import Kingfisher

final class MainViewCell: UITableViewCell {
    
    // MARK: - Variable
    static let identifier = "MainViewCell"
    
    // MARK: - GUI Variables
    lazy var containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    lazy var imageViewCell: UIImageView = {
        let imgView = UIImageView()
        imgView.translatesAutoresizingMaskIntoConstraints = false
        imgView.contentMode = .scaleAspectFit
        return imgView
    }()
    
    lazy var titleLblCell: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .black
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.numberOfLines = 0
        return label
    }()
    
    lazy var detailLblCell: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .black
        label.font = .systemFont(ofSize: 15, weight: .regular)
        label.numberOfLines = 0
        return label
    }()
    
    lazy var vStack: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.alignment = .leading
        stack.distribution = .fill
        stack.spacing = 5
        stack.addArrangedSubview(titleLblCell)
        stack.addArrangedSubview(detailLblCell)
        return stack
    }()
    
    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        addSubviews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Methods
    private func addSubviews() {
        contentView.addSubview(containerView)
        containerView.addSubview(imageViewCell)
        containerView.addSubview(vStack)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            imageViewCell.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            imageViewCell.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            imageViewCell.widthAnchor.constraint(equalToConstant: 132),
            
            vStack.leadingAnchor.constraint(equalTo: imageViewCell.trailingAnchor, constant: 10),
            vStack.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -5),
            vStack.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
        ])
    }
    
    func setMainModel(model: MainModel) {
        imageViewCell.kf.setImage(with: URL(string: model.imageURL))
        titleLblCell.text = model.title
        detailLblCell.text = model.detail
    }
}
