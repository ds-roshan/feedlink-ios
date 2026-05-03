import Foundation

struct UserProfile: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let isVerified: Bool
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case isVerified = "is_verified"
    }
}
