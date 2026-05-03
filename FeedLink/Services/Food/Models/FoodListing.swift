import Foundation

struct FoodTag: Codable, Hashable {
    let slug: String
    let name: String
    let category: String
}

struct LocationData: Codable, Hashable {
    let lat: Double
    let lng: Double
}

struct FoodListing: Codable, Identifiable, Hashable {
    let id: String
    let title: String
    let description: String?
    let quantity: String
    let tags: [FoodTag]?
    let photos: [String]?
    let expiresAt: String
    let pickupBefore: String?
    let pickupInstructions: String?
    let status: String
    let latitude: Double?
    let longitude: Double?
    let location: LocationData?
    let address: String?
    let distanceKm: Double?
    let donor: UserProfile?
    let claimedBy: UserProfile?
    let confirmedAt: String?
    let createdAt: String
    
    var foodType: String {
        guard let tags = tags else { return "human" }
        if tags.contains(where: { $0.slug == "for_animals" }) {
            return "animal"
        }
        return "human"
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case quantity
        case tags
        case photos
        case expiresAt = "expires_at"
        case pickupBefore = "pickup_before"
        case pickupInstructions = "pickup_instructions"
        case status
        case latitude
        case longitude
        case location
        case address
        case distanceKm = "distance_km"
        case donor
        case claimedBy = "claimed_by"
        case confirmedAt = "confirmed_at"
        case createdAt = "created_at"
    }
}
