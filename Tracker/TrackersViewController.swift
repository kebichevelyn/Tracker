import UIKit

final class TrackersViewController: UIViewController {
    
    // MARK: - UI Elements
    private lazy var plusButton : UIButton = {
        let button = UIButton(type: .custom)
        let customImage = UIImage(named: "plus_button")
        button.setImage(customImage, for: .normal)
        
        button.addTarget(self, action: #selector(plusButtonTapped), for: .touchUpInside)
        
        button.frame = CGRect(x: 0, y: 0, width: 42, height: 42)
        return button
    }()
    
    private let dateButton: UIButton = {
        let button = UIButton()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yy"
        let currentDate = formatter.string(from: Date())
        
        button.setTitle(currentDate, for: .normal)
        button.setTitleColor(.ypBlackIOS, for: .normal)
        button.backgroundColor = UIColor(resource: .ypBackgroundIOS)
        button.layer.cornerRadius = 8
        
        button.layer.masksToBounds = true
        button.clipsToBounds = true       
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .ypWhiteIOS
        setupTitle()
    }
    
    private func setupTitle() {
        title = "Трекеры"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationController?.navigationBar.largeTitleTextAttributes = [
            .foregroundColor: UIColor.black,
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        
        setupNavigationButtons()
    }
    
    private func setupNavigationButtons() {
        let plusBarButton = UIBarButtonItem(customView: plusButton)
        navigationItem.leftBarButtonItem = plusBarButton
        
        let dateBarButton = UIBarButtonItem(customView: dateButton)
        navigationItem.rightBarButtonItem = dateBarButton
        
        NSLayoutConstraint.activate([
            dateButton.widthAnchor.constraint(equalToConstant: 77),
            dateButton.heightAnchor.constraint(equalToConstant: 34)
        ])
        
        print("✅ Кнопки навигации добавлены")
    }
    
    @objc private func plusButtonTapped() {
    }
}

