import UIKit

final class DealTableViewCell: UITableViewCell {
    
    // MARK: - UI Components

    private let dealImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 8
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let salePriceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 16)
        label.textColor = .systemRed
        return label
    }()

    private let regularPriceLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 13)
        label.textColor = .gray
        label.isHidden = true 
        return label
    }()

    private let onlineLabel: UILabel = {
        let label = UILabel()
        label.text = "Online"
        label.font = UIFont.systemFont(ofSize: 13)
        label.textColor = .darkGray
        return label
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 2
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        return label
    }()

    private let stockLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 13)
        label.textColor = .systemGreen
        label.numberOfLines = 1
        return label
    }()

    private let priceStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 4
        stack.alignment = .center
        return stack
    }()

    private let infoStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 4
        return stack
    }()

    private let mainStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 12
        stack.alignment = .top
        return stack
    }()

    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup Views
    private func setupViews() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .white

        priceStack.addArrangedSubview(salePriceLabel)
        priceStack.addArrangedSubview(regularPriceLabel)
        
        salePriceLabel.setContentHuggingPriority(.required, for: .horizontal)
        salePriceLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        regularPriceLabel.setContentHuggingPriority(.defaultLow, for: .horizontal)
        regularPriceLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)

        infoStack.addArrangedSubview(priceStack)
        infoStack.addArrangedSubview(onlineLabel)
        infoStack.addArrangedSubview(titleLabel)
        infoStack.addArrangedSubview(stockLabel)

        mainStack.addArrangedSubview(dealImageView)
        mainStack.addArrangedSubview(infoStack)

        contentView.addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            mainStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            mainStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),

            dealImageView.widthAnchor.constraint(equalToConstant: 100),
            dealImageView.heightAnchor.constraint(equalToConstant: 100)
        ])
    }

    // MARK: - Configure Cell
    func configure(with viewModel: DealCellPresentable) {
        if let imageUrl = viewModel.imageUrl {
            dealImageView.loadImage(from: imageUrl)
        }

        salePriceLabel.text = viewModel.salePrice
        regularPriceLabel.text = viewModel.regularPrice
        titleLabel.text = viewModel.title
        stockLabel.attributedText = viewModel.stockStatusAttributed

        // Hide regular price label if empty
        if viewModel.regularPrice.isEmpty {
            regularPriceLabel.isHidden = true
        } else {
            regularPriceLabel.isHidden = false
        }
    }
}
