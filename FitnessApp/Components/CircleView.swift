
import UIKit

protocol CircleAnimationDelegate: AnyObject {
    func animationDidFinish()
}

class CircleView: UIView {
    
    private let baseShapeLayer = CAShapeLayer()
    private let overShapeLayer = CAShapeLayer()
    private let gradientLayer = CAGradientLayer()
    
    private let lineWidth = 40.0
    
    var delegate: CircleAnimationDelegate?
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        setupLayers()
        
    }
    
    private func setupLayers() {
        
        let rect = bounds.insetBy(dx: lineWidth / 2, dy: lineWidth / 2)
        let path = UIBezierPath(ovalIn: rect).cgPath
        
        baseShapeLayer.path = path
        baseShapeLayer.fillColor = nil
        baseShapeLayer.lineWidth = lineWidth
        baseShapeLayer.strokeColor = UIColor.black.withAlphaComponent(0.7).cgColor
        
        overShapeLayer.path = path
        overShapeLayer.frame = bounds
        overShapeLayer.fillColor = nil
        overShapeLayer.lineWidth = lineWidth
        overShapeLayer.lineCap = .round
        overShapeLayer.strokeColor = UIColor.black.cgColor
        overShapeLayer.strokeEnd = 0
        
        layer.addSublayer(baseShapeLayer)
        
        gradientLayer.frame = bounds
        gradientLayer.locations = [0.0, 1.0]
        gradientLayer.colors = [UIColor(resource: .primary).cgColor, UIColor(resource: .secondary).cgColor]
        gradientLayer.mask = overShapeLayer
        
        overShapeLayer.transform = CATransform3DMakeRotation(-.pi / 2, 0, 0, 1)
        
        layer.addSublayer(gradientLayer)
    }
    
    func animateProgress(_ duration: Int) {

        CATransaction.begin()
        CATransaction.setCompletionBlock { [weak self] in
            guard let self else {return}
            self.overShapeLayer.strokeEnd = 0
            delegate?.animationDidFinish()
        }
        
        let animation = CABasicAnimation(keyPath: "strokeEnd")
        
        animation.fromValue = overShapeLayer.strokeEnd
        animation.toValue = 1
        animation.repeatCount = 1
        animation.duration = CFTimeInterval(duration)
        animation.timingFunction = CAMediaTimingFunction(name: .linear)
        
        overShapeLayer.strokeEnd = 1
        overShapeLayer.add(animation, forKey: nil)
        
        CATransaction.commit()
        
    }
        
}
