import Foundation

struct OnboardingSlide {
    let iconName: String
    let title: String
}

extension OnboardingSlide {
    static let slides: [OnboardingSlide] = [
        OnboardingSlide(iconName: "house", title: "Welcome"),
        OnboardingSlide(iconName: "clock", title: "Good luck"),
    ]
}
