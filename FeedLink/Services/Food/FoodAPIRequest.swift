import Foundation

enum FoodAPIRequest: RequestProtocol {
    case getDonorListings(status: String?)
    case getDonorStats
    case createListing(params: [String: Any])
    case getListingDetail(id: Int)
    case getClaimsForListing(listingId: Int)
    case confirmClaim(listingId: Int, claimId: Int)
    case rejectClaim(listingId: Int, claimId: Int)
    case getNearbyListings(lat: Double, lng: Double, radius: Int, foodType: String?)
    
    // For Recipient
    case getRecipientClaims(status: String?)
    case claimListing(listingId: Int, note: String?)
    
    var path: String {
        switch self {
        case .getDonorListings, .createListing:
            return "/donor/listings"
        case .getDonorStats:
            return "/donor/stats"
        case .getListingDetail(let id):
            return "/donor/listings/\(id)"
        case .getClaimsForListing(let listingId):
            return "/donor/listings/\(listingId)/claims"
        case .confirmClaim(let listingId, let claimId):
            return "/donor/listings/\(listingId)/claims/\(claimId)/confirm"
        case .rejectClaim(let listingId, let claimId):
            return "/donor/listings/\(listingId)/claims/\(claimId)/reject"
        case .getNearbyListings:
            return "/listings/nearby"
        case .getRecipientClaims:
            return "/recipient/claims"
        case .claimListing(let listingId, _):
            return "/recipient/listings/\(listingId)/claim"
        }
    }
    
    var params: [String : Any] {
        switch self {
        case .getDonorListings, .getDonorStats:
            return [:]
        case .createListing(let params):
            return params
        case .getNearbyListings:
            return [:]
        case .getRecipientClaims:
            return [:]
        case .claimListing(_, let note):
            var params: [String: Any] = [:]
            if let note = note {
                params["note"] = note
            }
            return params
        default:
            return [:]
        }
    }
    
    var urlParams: [String: String] {
        switch self {
        case .getDonorListings(let status):
            if let status = status {
                return ["status": status]
            }
            return [:]
        case .getDonorStats:
            return [:]
        case .getNearbyListings(let lat, let lng, let radius, let foodType):
            var params: [String: String] = [
                "lat": "\(lat)",
                "lng": "\(lng)",
                "radius": "\(radius)"
            ]
            if let foodType = foodType {
                params["food_type"] = foodType
            }
            return params
        case .getRecipientClaims(let status):
            if let status = status {
                return ["status": status]
            }
            return [:]
        default:
            return [:]
        }
    }
    
    var requestType: RequestType {
        switch self {
        case .getDonorListings, .getDonorStats, .getListingDetail, .getClaimsForListing, .getNearbyListings, .getRecipientClaims:
            return .GET
        case .createListing, .confirmClaim, .rejectClaim, .claimListing:
            return .POST
        }
    }
    
    var addAuthorizationToken: Bool {
        return true
    }
}
