import Foundation

enum FoodAPIRequest: RequestProtocol {
    case getDonorListings(status: String?)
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
            return "/api/donor/listings"
        case .getListingDetail(let id):
            return "/api/donor/listings/\(id)"
        case .getClaimsForListing(let listingId):
            return "/api/donor/listings/\(listingId)/claims"
        case .confirmClaim(let listingId, let claimId):
            return "/api/donor/listings/\(listingId)/claims/\(claimId)/confirm"
        case .rejectClaim(let listingId, let claimId):
            return "/api/donor/listings/\(listingId)/claims/\(claimId)/reject"
        case .getNearbyListings:
            return "/api/listings/nearby"
        case .getRecipientClaims:
            return "/api/recipient/claims"
        case .claimListing(let listingId, _):
            return "/api/recipient/listings/\(listingId)/claim"
        }
    }
    
    var params: [String : Any] {
        switch self {
        case .getDonorListings(let status):
            if let status = status {
                return ["status": status]
            }
            return [:]
        case .createListing(let params):
            return params
        case .getNearbyListings(let lat, let lng, let radius, let foodType):
            var params: [String: Any] = [
                "lat": lat,
                "lng": lng,
                "radius": radius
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
    
    var requestType: RequestType {
        switch self {
        case .getDonorListings, .getListingDetail, .getClaimsForListing, .getNearbyListings, .getRecipientClaims:
            return .GET
        case .createListing, .confirmClaim, .rejectClaim, .claimListing:
            return .POST
        }
    }
}
