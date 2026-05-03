import Foundation

struct UserProfile: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let isVerified: Bool
    let contact: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case isVerified = "is_verified"
        case contact
    }
}
