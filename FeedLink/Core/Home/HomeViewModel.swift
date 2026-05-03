import Foundation
import Observation

@MainActor
protocol HomeInteractor {
    func getDonorListings(status: String?) async throws -> [FoodListing]
    func getDonorStats() async throws -> DonorStats
}

extension CoreInteractor: HomeInteractor {}

@Observable
@MainActor
class HomeViewModel {
    let interactor: HomeInteractor
    
    var activeListings: [FoodListing] = []
    var donorStats: DonorStats?
    var isLoading = false
    var errorMessage: String?
    
    init(interactor: HomeInteractor) {
        self.interactor = interactor
    }
    
    func loadData() {
        isLoading = true
        defer { isLoading = false }
        Task {
            do {
                async let listingsTask = interactor.getDonorListings(status: "active")
                async let statsTask = interactor.getDonorStats()
                
                activeListings = try await listingsTask
                donorStats = try await statsTask
            } catch {
                errorMessage = error.localizedDescription
            }
        }
    }
}
