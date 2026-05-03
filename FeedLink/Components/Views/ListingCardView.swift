import SwiftUI

struct ListingCardView: View {
    let listing: FoodListing
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Placeholder for image
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.green.opacity(0.1))
                .frame(width: 60, height: 60)
                .overlay {
                    if listing.foodType == "human" {
                        Text("🍱").font(.title)
                    } else {
                        Text("🐾").font(.title)
                    }
                }
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(listing.title)
                        .font(.headline)
                        .foregroundColor(.primary)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    if listing.status == "active" {
                        StatusBadge(text: "Active", color: .green)
                    }
                }
                
                Text("\(listing.quantity) • \(listing.donor?.name ?? "Unknown")")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack {
                    if listing.foodType == "human" {
                        StatusBadge(text: "Human Safe", color: .blue, icon: "👦")
                    } else if listing.foodType == "animal" {
                        StatusBadge(text: "Animal Safe", color: .purple, icon: "🐾")
                    }
                }
                .padding(.top, 2)
                
                HStack {
                    Image(systemName: "clock")
                        .font(.caption)
                        .foregroundColor(.gray)
                    // Simplified display for now
                    if let pickupBefore = listing.pickupBefore {
                        Text(pickupBefore)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    StatusBadge(text: "Urgent", color: .red)
                }
                .padding(.top, 4)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
