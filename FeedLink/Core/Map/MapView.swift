import SwiftUI
import MapKit

struct MapView: View {
    @Bindable var viewModel: MapViewModel
    
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 27.7172, longitude: 85.3240),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    var body: some View {
        NavigationStack {
            Map(coordinateRegion: $region, annotationItems: viewModel.listings.filter({ $0.latitude != nil && $0.longitude != nil })) { listing in
                MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: listing.latitude!, longitude: listing.longitude!)) {
                    VStack {
                        Text(listing.foodType == "human" ? "🍱" : "🐾")
                            .font(.title)
                        Text(listing.title)
                            .font(.caption)
                            .background(Color(.systemBackground))
                            .cornerRadius(4)
                    }
                }
            }
            .ignoresSafeArea(edges: .top)
            .navigationTitle("Nearby")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                viewModel.fetchNearbyListings()
            }
        }
    }
}
