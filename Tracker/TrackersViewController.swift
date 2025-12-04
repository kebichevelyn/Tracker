import UIKit

final class TrackersViewController: UIViewController {
    
    // MARK: - UI Elements
    private lazy var plusButton : UIButton = {
        let button = UIButton(type: .custom)
        let customImage = UIImage(named: "plus_button")
        button.setImage(customImage, for: .normal)
        return button
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .ypWhiteIOS
    }
    
    
}

