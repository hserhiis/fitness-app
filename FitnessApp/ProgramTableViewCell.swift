
import UIKit

class ProgramTableViewCell: UITableViewCell {
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var durationLabel: UILabel!
    @IBOutlet weak var caloriesLabel: UILabel!
    @IBOutlet weak var lottieImageView: UIImageView!
    
    static let identifier = "ProgramTableViewCell"

    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectionStyle = .none
        let gradient = CAGradientLayer()
        gradient.colors = [UIColor.primary.cgColor, UIColor.secondary.cgColor]
        gradient.locations = [0.0, 1.0]
        gradient.bounds = containerView.bounds
        gradient.cornerRadius = 8
        containerView.layer.insertSublayer(gradient, at: 0)
        containerView.clipsToBounds = true
    }
    
    func configure(title: String, duration: Int, calories: Int, image: UIImage) {
        titleLabel.text = title
        durationLabel.text = "\(duration) seconds"
        caloriesLabel.text = "\(calories) cal"
        lottieImageView.image = image
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        containerView.layer.cornerRadius = 8
    }
    
}
