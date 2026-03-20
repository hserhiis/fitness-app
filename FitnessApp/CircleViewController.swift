
import UIKit
import Lottie

class CircleViewController: UIViewController {
    
    var program: Program?
    @IBOutlet weak var circleView: CircleView!
    @IBOutlet weak var lottieView: LottieAnimationView!
    
    private var currentExerciseIndex = 0
    

    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResults" {
            let destinationVC = segue.destination as! ResultsViewController
            destinationVC.delegate = self
        }
    }
    
    func playCurrentExercise() {
        guard let program = program else {return}
        guard currentExerciseIndex < program.exercises.count else {return}
        
        animateLottie(with: program.exercises[currentExerciseIndex].animationName)
        
        let timeInterval = Double(program.totalDuration) / Double(program.exercises.count)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(timeInterval)) { [weak self] in
            guard let self else {return}
            self.currentExerciseIndex += 1
            self.playCurrentExercise()
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("circle is disapeared")
    }
    
    private func animateLottie(with name: String) {
        lottieView.stop()
        lottieView.animation = LottieAnimation.named(name)
        lottieView.loopMode = .loop
        lottieView.contentMode = .scaleAspectFit
        lottieView.play()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        circleView.delegate = self
        circleView.animateProgress(program!.totalDuration)
        
        playCurrentExercise()
    }
}

extension CircleViewController: CircleAnimationDelegate {
    func animationDidFinish() {
        currentExerciseIndex = 0
        performSegue(withIdentifier: "goToResults", sender: nil)
    }
}

extension CircleViewController: ResultsViewControllerDelegate {
    func submitDidTouch() {
        dismiss(animated: true)
    }
}
