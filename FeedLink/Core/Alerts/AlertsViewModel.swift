import Observation
import Foundation

struct AppNotification: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let timeAgo: String
    let icon: String
    let isRead: Bool
}

@Observable
@MainActor
class AlertsViewModel {
    var notifications: [AppNotification] = [
        AppNotification(title: "New listing nearby", message: "Kathmandu Kitchen posted 30 portions of Dal Bhat", timeAgo: "19m ago", icon: "🍱", isRead: false),
        AppNotification(title: "Pickup confirmed!", message: "Helping Hands Nepal will pick up your listing at 12:30 PM", timeAgo: "1h ago", icon: "✅", isRead: false),
        AppNotification(title: "Listing expiring soon", message: "Your \"Rice & Vegetable Scraps\" listing expires in 2 hours", timeAgo: "2h ago", icon: "⏰", isRead: true),
        AppNotification(title: "Verification approved! 🎉", message: "Your organization has been verified. You now have full access.", timeAgo: "1d ago", icon: "🎉", isRead: true),
        AppNotification(title: "Pickup cancelled", message: "The pickup for \"Momo Filling\" has been cancelled by the recipient.", timeAgo: "2d ago", icon: "❌", isRead: true)
    ]
    
    func markAllRead() {
        // Implement logic
    }
}
