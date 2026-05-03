import Foundation
import Observation

@MainActor
protocol MyListingsInteractor {
    func getDonorListings(status: String?) async throws -> [FoodListing]
}

extension CoreInteractor: MyListingsInteractor {}

@Observable
@MainActor
class MyListingsViewModel {
    let interactor: MyListingsInteractor
    
    var listings: [FoodListing] = []
    var isLoading = false
    var errorMessage: String?
    
    var selectedTab: String = "active" {
        didSet {
            Task {
                await fetchListings()
            }
        }
    }
    
    let tabs = ["active", "claimed", "completed", "expired"]
    
    init(interactor: MyListingsInteractor) {
        self.interactor = interactor
    }
    
    func fetchListings() async {
        isLoading = true
        errorMessage = nil
        do {
            listings = try await interactor.getDonorListings(status: selectedTab)
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }
}
