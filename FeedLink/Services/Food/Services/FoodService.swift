import Foundation
import Observation

protocol FoodService {
    func getDonorListings(status: String?) async throws -> [FoodListing]
    func getDonorStats() async throws -> DonorStats
    func createListing(params: [String: Any]) async throws -> FoodListing
    func getNearbyListings(lat: Double, lng: Double, radius: Int, foodType: String?) async throws -> [FoodListing]
    func getListingDetail(id: Int) async throws -> FoodListing
    func getClaimsForListing(listingId: Int) async throws -> [Claim]
    func confirmClaim(listingId: Int, claimId: Int) async throws -> Claim
    func rejectClaim(listingId: Int, claimId: Int) async throws -> Claim
    func getRecipientClaims(status: String?) async throws -> [Claim]
    func claimListing(listingId: Int, note: String?) async throws -> Claim
}

struct APIFoodService: FoodService {
    private let requestManager: RequestManagerProtocol
    
    init(requestManager: RequestManagerProtocol) {
        self.requestManager = requestManager
    }
    
    func getDonorListings(status: String?) async throws -> [FoodListing] {
        let request = FoodAPIRequest.getDonorListings(status: status)
        let response: BaseResponse<[FoodListing]> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func getDonorStats() async throws -> DonorStats {
        let request = FoodAPIRequest.getDonorStats
        let response: BaseResponse<DonorStats> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func createListing(params: [String: Any]) async throws -> FoodListing {
        let request = FoodAPIRequest.createListing(params: params)
        let response: BaseResponse<FoodListing> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func getNearbyListings(lat: Double, lng: Double, radius: Int, foodType: String?) async throws -> [FoodListing] {
        let request = FoodAPIRequest.getNearbyListings(lat: lat, lng: lng, radius: radius, foodType: foodType)
        let response: BaseResponse<[FoodListing]> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func getListingDetail(id: Int) async throws -> FoodListing {
        let request = FoodAPIRequest.getListingDetail(id: id)
        let response: BaseResponse<FoodListing> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func getClaimsForListing(listingId: Int) async throws -> [Claim] {
        let request = FoodAPIRequest.getClaimsForListing(listingId: listingId)
        let response: BaseResponse<[Claim]> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func confirmClaim(listingId: Int, claimId: Int) async throws -> Claim {
        let request = FoodAPIRequest.confirmClaim(listingId: listingId, claimId: claimId)
        let response: BaseResponse<Claim> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func rejectClaim(listingId: Int, claimId: Int) async throws -> Claim {
        let request = FoodAPIRequest.rejectClaim(listingId: listingId, claimId: claimId)
        let response: BaseResponse<Claim> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func getRecipientClaims(status: String?) async throws -> [Claim] {
        let request = FoodAPIRequest.getRecipientClaims(status: status)
        let response: BaseResponse<[Claim]> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
    
    func claimListing(listingId: Int, note: String?) async throws -> Claim {
        let request = FoodAPIRequest.claimListing(listingId: listingId, note: note)
        let response: BaseResponse<Claim> = try await requestManager.perform(request)
        return try response.unwrapData()
    }
}

struct MockFoodService: FoodService {
    func getDonorListings(status: String?) async throws -> [FoodListing] {
        return [
            FoodListing(id: "1", title: "Fresh Dal Bhat (30 portions)", description: nil, quantity: "30 portions", tags: [FoodTag(slug: "for_humans", name: "For Humans", category: "audience")], photos: nil, expiresAt: "2026-04-19T14:00:00Z", pickupBefore: "2026-04-19T14:00:00Z", pickupInstructions: nil, status: "active", latitude: nil, longitude: nil, location: nil, address: nil, distanceKm: nil, donor: UserProfile(id: "1", name: "Kathmandu Kitchen", isVerified: true, contact: nil), claimedBy: nil, confirmedAt: nil, createdAt: "2026-04-19T10:00:00Z"),
            FoodListing(id: "2", title: "Rice & Vegetable Scraps", description: nil, quantity: "5 kg", tags: [FoodTag(slug: "for_animals", name: "For Animals", category: "audience")], photos: nil, expiresAt: "2026-04-19T18:00:00Z", pickupBefore: "2026-04-19T18:00:00Z", pickupInstructions: nil, status: "active", latitude: nil, longitude: nil, location: nil, address: nil, distanceKm: nil, donor: UserProfile(id: "1", name: "Kathmandu Kitchen", isVerified: true, contact: nil), claimedBy: nil, confirmedAt: nil, createdAt: "2026-04-19T10:00:00Z")
        ]
    }
    func getDonorStats() async throws -> DonorStats {
        return DonorStats(listingsCompleted: 12, listingsActive: 2, listingsCancelled: 0, listingsExpired: 0, uniqueRecipientsServed: 8)
    }
    func createListing(params: [String: Any]) async throws -> FoodListing { fatalError() }
    func getNearbyListings(lat: Double, lng: Double, radius: Int, foodType: String?) async throws -> [FoodListing] { [] }
    func getListingDetail(id: Int) async throws -> FoodListing { fatalError() }
    func getClaimsForListing(listingId: Int) async throws -> [Claim] { [] }
    func confirmClaim(listingId: Int, claimId: Int) async throws -> Claim { fatalError() }
    func rejectClaim(listingId: Int, claimId: Int) async throws -> Claim { fatalError() }
    func getRecipientClaims(status: String?) async throws -> [Claim] { [] }
    func claimListing(listingId: Int, note: String?) async throws -> Claim { fatalError() }
}

@Observable
@MainActor
class FoodManager {
    private let service: FoodService
    
    init(service: FoodService) {
        self.service = service
    }
    
    func getDonorListings(status: String? = nil) async throws -> [FoodListing] { try await service.getDonorListings(status: status) }
    func getDonorStats() async throws -> DonorStats { try await service.getDonorStats() }
    func createListing(params: [String: Any]) async throws -> FoodListing { try await service.createListing(params: params) }
    func getNearbyListings(lat: Double, lng: Double, radius: Int = 5, foodType: String? = nil) async throws -> [FoodListing] { try await service.getNearbyListings(lat: lat, lng: lng, radius: radius, foodType: foodType) }
    func getListingDetail(id: Int) async throws -> FoodListing { try await service.getListingDetail(id: id) }
    func getClaimsForListing(listingId: Int) async throws -> [Claim] { try await service.getClaimsForListing(listingId: listingId) }
    func confirmClaim(listingId: Int, claimId: Int) async throws -> Claim { try await service.confirmClaim(listingId: listingId, claimId: claimId) }
    func rejectClaim(listingId: Int, claimId: Int) async throws -> Claim { try await service.rejectClaim(listingId: listingId, claimId: claimId) }
    func getRecipientClaims(status: String? = nil) async throws -> [Claim] { try await service.getRecipientClaims(status: status) }
    func claimListing(listingId: Int, note: String?) async throws -> Claim { try await service.claimListing(listingId: listingId, note: note) }
}
