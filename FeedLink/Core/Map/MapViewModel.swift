import Observation
import Foundation

@MainActor
protocol MapInteractor {
    func getNearbyListings(lat: Double, lng: Double, radius: Int, foodType: String?) async throws -> [FoodListing]
}

extension CoreInteractor: MapInteractor {}

@Observable
@MainActor
class MapViewModel {
    private let interactor: MapInteractor
    var listings: [FoodListing] = []
    
    init(interactor: MapInteractor) {
        self.interactor = interactor
    }
    
    func fetchNearbyListings() {
        Task {
            do {
                // Using mock coordinates for Kathmandu
                listings = try await interactor.getNearbyListings(lat: 27.7172, lng: 85.3240, radius: 5, foodType: nil)
            } catch {
                print("Failed to fetch nearby listings: \(error)")
            }
        }
    }
}
