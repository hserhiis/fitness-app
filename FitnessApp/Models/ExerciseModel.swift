
import Foundation
import UIKit

struct Program {
    let id: ProgramType
    let title: String
    let image: UIImage
    let exercises: [Exercise]
    let calories: Int

    var totalDuration: Int {
        exercises.reduce(0) { $0 + $1.duration }
    }
}

enum ProgramType: String, CaseIterable {
    case beginner
    case intermediate
    case advanced
}

struct Exercise {
    let animationName: String
    let duration: Int
}

struct ProgramFactory {
    static func make(_ type: ProgramType) -> Program {
        switch type {
        case .beginner:
            return Program(
                id: ProgramType.beginner,
                title: "Beginner",
                image: UIImage(resource: .ladyStretch),
                exercises: [
                    Exercise(animationName: "pushups", duration: 20)
                ],
                calories: 20
            )
        case .intermediate:
            return Program(
                id: .intermediate,
                title: "Intermediate",
                image: UIImage(resource: .ladyJump),
                exercises: [
                    Exercise(animationName: "pushups", duration: 20),
                    Exercise(animationName: "jumpingjack", duration: 20)
                ],
                calories: 40
            )

        case .advanced:
            return Program(
                id: .advanced,
                title: "Advanced",
                image: UIImage(resource: .manLunge),
                exercises: [
                    Exercise(animationName: "jumpingjack", duration: 20),
                    Exercise(animationName: "pushups", duration: 20),
                    Exercise(animationName: "jumpingjack", duration: 20)
                ],
                calories: 60
            )
        }
    }
}
