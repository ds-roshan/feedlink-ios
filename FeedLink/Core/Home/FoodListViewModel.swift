//
//  FoodListViewModel.swift
//  FeedLink
//
//  Created by roshan lamichhane on 3/26/26.
//

import Observation

@MainActor
protocol FoodListInteractor {
    func getNearbyListings(lat: Double, lng: Double, radius: Int, foodType: String?) async throws -> [FoodListing]
}

extension CoreInteractor: FoodListInteractor {}

@MainActor
@Observable
class FoodListViewModel {
    private let interactor: FoodListInteractor
    
    private(set) var foods: [FoodListing] = []
    var showAlert: AnyAppAlert?
    
    init(interactor: FoodListInteractor) {
        self.interactor = interactor
    }
    
    func fetchFoods() async {
        do {
            let foods = try await interactor.getNearbyListings(lat: 27.7172, lng: 85.3240, radius: 5, foodType: nil)
            self.foods = foods
        } catch {
            showAlert = AnyAppAlert(error: error)
        }
    }
}
