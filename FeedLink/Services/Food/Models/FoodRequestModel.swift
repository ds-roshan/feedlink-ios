import Foundation

struct FoodRequestModel: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let description: String?
    let quantityNeeded: String
    let foodType: String
    let neededBy: String
    let status: String
    let latitude: Double?
    let longitude: Double?
    let address: String?
    let distanceKm: Double?
    let recipient: UserProfile?
    let acceptedBy: UserProfile?
    let createdAt: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case quantityNeeded = "quantity_needed"
        case foodType = "food_type"
        case neededBy = "needed_by"
        case status
        case latitude
        case longitude
        case address
        case distanceKm = "distance_km"
        case recipient
        case acceptedBy = "accepted_by"
        case createdAt = "created_at"
    }
}
