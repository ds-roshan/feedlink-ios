import Foundation
import Observation

@MainActor
protocol HomeInteractor {
    func getDonorListings(status: String?) async throws -> [FoodListing]
}

extension CoreInteractor: HomeInteractor {}

@Observable
@MainActor
class HomeViewModel {
    let interactor: HomeInteractor
    
    var activeListings: [FoodListing] = []
    var isLoading = false
    var errorMessage: String?
    
    init(interactor: HomeInteractor) {
        self.interactor = interactor
    }
    
    func loadData() {
        isLoading = true
        Task {
            do {
                activeListings = try await interactor.getDonorListings(status: "active")
                isLoading = false
            } catch {
                errorMessage = error.localizedDescription
                isLoading = false
            }
        }
    }
}
