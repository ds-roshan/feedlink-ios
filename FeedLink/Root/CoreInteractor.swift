//
//  CoreInteractor.swift
//  FeedLink
//
//  Created by roshan lamichhane on 1/21/26.
//

import Foundation

@MainActor
struct CoreInteractor {
    private let appState: AppState
    private let authManager: AuthManager
    private let foodManager: FoodManager
    
    init(container: DependencyContainer) {
        self.authManager = container.resolve(AuthManager.self)!
        self.appState = container.resolve(AppState.self)!
        self.foodManager = container.resolve(FoodManager.self)!
    }
    
    // MARK: - AppState
    
    var showTabBar: Bool {
        appState.showTabBar
    }
    
    func updateViewState(showTabbarView: Bool) {
        appState.updateViewState(showTabbarView: showTabbarView)
    }
    
    // MARK: - Auth Manager
    func login(email: String, password: String) async throws -> AuthResponse {
        try await authManager.login(email: email, password: password)
    }
    
    func register(name: String, email: String, contact: String, password: String, role: String, location: (lat: Double, long: Double)) async throws -> AuthResponse {
        try await authManager.register(name: name, email: email, contact: contact, password: password, role: role, location: location)
    }
    
    func verify(email: String, code: String) async throws -> AuthResponse {
        try await authManager.verify(email: email, code: code)
    }
    
    func resendCode(email: String) async throws -> AuthResponse {
        try await authManager.resendCode(email: email)
    }
    
    // MARK: - Food Manager
    
    func getDonorListings(status: String? = nil) async throws -> [FoodListing] {
        try await foodManager.getDonorListings(status: status)
    }
    
    func getDonorStats() async throws -> DonorStats {
        try await foodManager.getDonorStats()
    }
    
    func createListing(params: [String: Any]) async throws -> FoodListing {
        try await foodManager.createListing(params: params)
    }
    
    func getNearbyListings(lat: Double, lng: Double, radius: Int = 5, foodType: String? = nil) async throws -> [FoodListing] {
        try await foodManager.getNearbyListings(lat: lat, lng: lng, radius: radius, foodType: foodType)
    }
    
    func getListingDetail(id: Int) async throws -> FoodListing {
        try await foodManager.getListingDetail(id: id)
    }
    
    func getClaimsForListing(listingId: Int) async throws -> [Claim] {
        try await foodManager.getClaimsForListing(listingId: listingId)
    }
    
    func confirmClaim(listingId: Int, claimId: Int) async throws -> Claim {
        try await foodManager.confirmClaim(listingId: listingId, claimId: claimId)
    }
    
    func rejectClaim(listingId: Int, claimId: Int) async throws -> Claim {
        try await foodManager.rejectClaim(listingId: listingId, claimId: claimId)
    }
    
    func getRecipientClaims(status: String? = nil) async throws -> [Claim] {
        try await foodManager.getRecipientClaims(status: status)
    }
    
    func claimListing(listingId: Int, note: String?) async throws -> Claim {
        try await foodManager.claimListing(listingId: listingId, note: note)
    }
}
