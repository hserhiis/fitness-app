
import UIKit
import Lottie

protocol ResultsViewControllerDelegate: AnyObject {
    func submitDidTouch()
}

class ResultsViewController: UIViewController {

    @IBOutlet weak var resultsView: UIView!
    @IBOutlet weak var lottieView: LottieAnimationView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var submitButton: ShadowButton!
    
    weak var delegate: ResultsViewControllerDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor.black.withAlphaComponent(0.7)

        submitButton.tintColor = .white
        submitButton.titleLabel?.text = "Submit"
        
        titleLabel.font = UIFont.style(.h1)
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("results is dissapeared")
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        submitButton.layer.cornerRadius = 6
        resultsView.layer.cornerRadius = 6
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        startAnimation()
    }
    
    private func startAnimation() {
        lottieView.animation = LottieAnimation.named("trophy")
        lottieView.loopMode = .playOnce
        lottieView.contentMode = .scaleAspectFit
        lottieView.play()
    }
    
    @IBAction func submitButtonTapped(_ sender: ShadowButton) {
        dismiss(animated: true)
        delegate?.submitDidTouch()
    }
    
}
