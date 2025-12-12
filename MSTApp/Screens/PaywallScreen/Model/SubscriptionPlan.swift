import Foundation

enum SubscriptionPlan {
    case monthly
    case yearly
    
    var title: String {
        switch self {
        case .monthly:
            return "199 / месяц"
        case .yearly:
            return "999 / год (скидка 58%)"
        }
    }
    
    var price: String {
        switch self {
        case .monthly:
            return "199"
        case .yearly:
            return "999"
        }
    }
    
    var discount: String? {
        switch self {
        case .monthly:
            return nil
        case .yearly:
            return "скидка 58%"
        }
    }
}
