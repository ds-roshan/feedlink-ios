import SwiftUI

struct HomeView: View {
    @Environment(CoreBuilder.self) private var builder
    @Bindable var viewModel: HomeViewModel
    @State private var showAddListing = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Stats Cards
                        if let stats = viewModel.donorStats {
                            let totalListings = stats.listingsCompleted + stats.listingsActive + stats.listingsCancelled + stats.listingsExpired
                            HStack(spacing: 16) {
                                StatCard(icon: "cube.box", title: "\(totalListings)", subtitle: "Listings Created", color: .green)
                                StatCard(icon: "arrow.2.squarepath", title: "\(stats.listingsCompleted)", subtitle: "Pickups Completed", color: .orange)
                            }
                            .padding(.horizontal)
                        } else {
                            HStack(spacing: 16) {
                                StatCard(icon: "cube.box", title: "-", subtitle: "Listings Created", color: .green)
                                StatCard(icon: "arrow.2.squarepath", title: "-", subtitle: "Pickups Completed", color: .orange)
                            }
                            .padding(.horizontal)
                        }
                        
                        // Active Listings Header
                        HStack {
                            Text("Active Listings")
                                .font(.title3)
                                .bold()
                            
                            Spacer()
                            
                            Button("See All") {
                                // Action for See All
                            }
                            .foregroundColor(.green)
                            .font(.subheadline)
                        }
                        .padding(.horizontal)
                        
                        // Listings List
                        if viewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else if let error = viewModel.errorMessage {
                            Text(error)
                                .foregroundColor(.red)
                                .padding()
                        } else if viewModel.activeListings.isEmpty {
                            Text("No active listings")
                                .foregroundColor(.gray)
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            LazyVStack(spacing: 16) {
                                ForEach(viewModel.activeListings) { listing in
                                    ListingCardView(listing: listing)
                                        .padding(.horizontal)
                                }
                            }
                        }
                        
                        Spacer().frame(height: 80) // For TabBar and FAB
                    }
                    .padding(.top)
                }
                
                // FAB
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        FloatingActionButton {
                            showAddListing = true
                        }
                        .padding()
                        .padding(.bottom, 60) // Above tab bar
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack {
                        Image(systemName: "leaf.circle.fill")
                            .foregroundColor(.green)
                            .font(.title2)
                        Text("FeedLink")
                            .font(.headline)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "bell.fill")
                            .foregroundColor(.gray)
                            .overlay(
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: 8, height: 8)
                                    .offset(x: 4, y: -4),
                                alignment: .topTrailing
                            )
                    }
                }
            }
            .onAppear {
                viewModel.loadData()
            }
            .sheet(isPresented: $showAddListing) {
                builder.addFoodView()
            }
        }
    }
}

struct StatCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(color)
                .padding(12)
                .background(color.opacity(0.1))
                .cornerRadius(12)
            
            Text(title)
                .font(.title2)
                .bold()
            
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
