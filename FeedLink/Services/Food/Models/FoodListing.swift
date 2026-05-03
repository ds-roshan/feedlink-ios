import Foundation

struct FoodListing: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let description: String?
    let quantity: String
    let foodType: String
    let photos: [String]?
    let expiresAt: String
    let pickupBefore: String
    let pickupInstructions: String?
    let status: String
    let latitude: Double?
    let longitude: Double?
    let address: String?
    let distanceKm: Double?
    let donor: UserProfile?
    let claimedBy: UserProfile?
    let createdAt: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case quantity
        case foodType = "food_type"
        case photos
        case expiresAt = "expires_at"
        case pickupBefore = "pickup_before"
        case pickupInstructions = "pickup_instructions"
        case status
        case latitude
        case longitude
        case address
        case distanceKm = "distance_km"
        case donor
        case claimedBy = "claimed_by"
        case createdAt = "created_at"
    }
}
