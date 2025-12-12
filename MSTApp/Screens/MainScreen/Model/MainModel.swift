import Foundation

struct MainModel {
    let imageURL: String
    let title: String
    let detail: String
}

struct FilterMealsResponse: Decodable {
    let meals: [FilterMeal]
}

struct FilterMeal: Decodable {
    let strMeal: String
    let strMealThumb: String
    let idMeal: String
}

enum MenuAPI {
    static func italian() -> EndPoint {
        EndPoint(path: "/api/json/v1/1/filter.php", query: ["a": "Italian"])
    }
}

