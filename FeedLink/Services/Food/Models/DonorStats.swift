import Foundation

struct DonorStats: Codable, Hashable {
    let listingsCompleted: Int
    let listingsActive: Int
    let listingsCancelled: Int
    let listingsExpired: Int
    let uniqueRecipientsServed: Int
    
    enum CodingKeys: String, CodingKey {
        case listingsCompleted = "listings_completed"
        case listingsActive = "listings_active"
        case listingsCancelled = "listings_cancelled"
        case listingsExpired = "listings_expired"
        case uniqueRecipientsServed = "unique_recipients_served"
    }
}
