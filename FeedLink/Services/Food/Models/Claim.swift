import Foundation

struct Claim: Codable, Identifiable, Hashable {
    let id: Int
    let foodListingId: Int
    let recipient: UserProfile
    let status: String
    let note: String?
    let createdAt: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case foodListingId = "food_listing_id"
        case recipient
        case status
        case note
        case createdAt = "created_at"
    }
}
