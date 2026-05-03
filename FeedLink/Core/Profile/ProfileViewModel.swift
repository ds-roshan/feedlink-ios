import SwiftUI
import Observation

@MainActor
protocol ProfileInteractor {
    func updateViewState(showTabbarView: Bool)
}

extension CoreInteractor: ProfileInteractor {}

@MainActor
@Observable
class ProfileViewModel {
    private let interactor: ProfileInteractor
    
    // Mock user profile data for UI
    var userName = "Kathmandu Kitchen"
    var userEmail = "kitchen@example.com"
    var initials = "K"
    var isDonor = true
    var isVerified = true
    
    var listingsCount = 12
    var kgDonated = 340
    
    init(interactor: ProfileInteractor) {
        self.interactor = interactor
    }
    
    func onLogoutPress() {
        print(">>> Logout <<<")
        interactor.updateViewState(showTabbarView: false)
    }
}
