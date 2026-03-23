import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var outputLabel: UILabel!
    @IBOutlet weak var addButton: UIButton!
    @IBOutlet weak var subButton: UIButton!
    @IBOutlet weak var resetButton: UIButton!
    @IBOutlet weak var stepButton: UIButton!

    private var outputValue: Int = 0 {
        didSet { outputLabel.text = "\(outputValue)" }
    }
    private var stepValue: Int = 2 {
        didSet { updateStepButton() }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        
        // Image
        imageView.image = UIImage(named: "gbc")
        imageView.contentMode = .scaleAspectFit

        // Title label
        titleLabel.text = "Lab Exercise"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 34)
        titleLabel.textAlignment = .center

        // Output label
        outputLabel.text = "\(outputValue)"
        outputLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        outputLabel.textAlignment = .center
        outputLabel.layer.borderColor = UIColor.gray.withAlphaComponent(0.5).cgColor
        outputLabel.layer.borderWidth = 1
        outputLabel.layer.cornerRadius = 10
        outputLabel.clipsToBounds = true

        // Style all buttons
        styleButton(addButton,   title: "Add +")
        styleButton(subButton,   title: "Sub -")
        styleButton(resetButton, title: "Reset")
        updateStepButton()
    }

    private func styleButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 22)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.clipsToBounds = true
    }

    private func updateStepButton() {
        styleButton(stepButton, title: "Step \(stepValue)")
    }

    // MARK: - Actions
    @IBAction func addTapped(_ sender: UIButton) {
        outputValue += stepValue
    }

    @IBAction func subTapped(_ sender: UIButton) {
        outputValue -= stepValue
    }

    @IBAction func resetTapped(_ sender: UIButton) {
        outputValue = 0
    }

    @IBAction func stepTapped(_ sender: UIButton) {
        stepValue = (stepValue == 2) ? 1 : 2
    }
}
