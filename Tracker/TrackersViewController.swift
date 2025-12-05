import UIKit

final class TrackersViewController: UIViewController {
    
    // MARK: - UI Elements
    private lazy var plusButton : UIButton = {
        let button = UIButton(type: .custom)
        let customImage = UIImage(named: "plus_button")
        button.setImage(customImage, for: .normal)
        print("✅ Используем кастомную иконку '+'")
        button.addTarget(self, action: #selector(plusButtonTapped), for: .touchUpInside)
        
        button.frame = CGRect(x: 0, y: 0, width: 42, height: 42)
        return button
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .ypWhiteIOS
        setupTitle()
        print("🎉 Экран загрузился!")
    }
    
    private func setupTitle() {
        title = "Трекеры"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationController?.navigationBar.largeTitleTextAttributes = [
            .foregroundColor: UIColor.black,
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        
        setupPlusButton()
        
        print("✅ Заголовок 'Трекеры' настроен")
    }
    
    private func setupPlusButton() {
           // Создаем UIBarButtonItem из нашей кнопки
           let plusBarButton = UIBarButtonItem(customView: plusButton)
           
           // Размещаем СЛЕВА в Navigation Bar
           navigationItem.leftBarButtonItem = plusBarButton
           
           print("✅ Кнопка '+' добавлена слева")
       }
       
       // 4. Действие при нажатии на кнопку "+" (НОВЫЙ КОД!)
       @objc private func plusButtonTapped() {
           print("➕ Кнопка '+' нажата!")
           // Позже здесь откроем экран создания трекера
       }
}

