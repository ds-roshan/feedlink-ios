import SwiftUI

struct MyListingsView: View {
    @Bindable var viewModel: MyListingsViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Custom segmented control (tabs)
                    HStack(spacing: 0) {
                        ForEach(viewModel.tabs, id: \.self) { tab in
                            Button(action: {
                                viewModel.selectedTab = tab
                            }) {
                                Text(tab.capitalized)
                                    .font(.subheadline)
                                    .fontWeight(viewModel.selectedTab == tab ? .semibold : .regular)
                                    .foregroundColor(viewModel.selectedTab == tab ? .primary : .secondary)
                                    .padding(.vertical, 10)
                                    .frame(maxWidth: .infinity)
                                    .background(
                                        viewModel.selectedTab == tab ? Color(.systemBackground) : Color.clear
                                    )
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(4)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(24)
                    .padding()
                    
                    // List of listings
                    if viewModel.isLoading {
                        Spacer()
                        ProgressView()
                        Spacer()
                    } else if let error = viewModel.errorMessage {
                        Spacer()
                        Text(error).foregroundColor(.red)
                        Spacer()
                    } else if viewModel.listings.isEmpty {
                        Spacer()
                        Text("No \(viewModel.selectedTab) listings found")
                            .foregroundColor(.gray)
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(viewModel.listings) { listing in
                                    ListingCardView(listing: listing)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 80) // For tab bar
                        }
                    }
                }
            }
            .navigationTitle("My Listings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("My Listings")
                        .font(.headline)
                        .bold()
                }
            }
            .task {
                await viewModel.fetchListings()
            }
        }
    }
}
