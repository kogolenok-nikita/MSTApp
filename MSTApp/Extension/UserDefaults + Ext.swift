import Foundation

extension UserDefaults {
    func getIsOnboardingFinished() -> Bool {
        return bool(forKey: "isOnboardingFinished")
    }

    func setIsOnboardingFinished(_ finished: Bool) {
        set(finished, forKey: "isOnboardingFinished")
        synchronize()
    }
    
    func getHasPremium() -> Bool {
        return bool(forKey: "hasPremium")
    }
    
    func setHasPremium(_ hasPremium: Bool) {
        set(hasPremium, forKey: "hasPremium")
        synchronize()
    }
}
