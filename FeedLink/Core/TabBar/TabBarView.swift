//
//  TabBarView.swift
//  FeedLink
//
//  Created by roshan lamichhane on 1/21/26.
//

import SwiftUI

struct TabBarView: View {
    @Environment(CoreBuilder.self) private var builder
    
    var body: some View {
        TabView {
            builder.homeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            
            builder.myListingsView()
                .tabItem {
                    Label("Listings", systemImage: "list.bullet.rectangle")
                }
            
            builder.mapView()
                .tabItem {
                    Label("Map", systemImage: "mappin.and.ellipse")
                }
                
            builder.alertsView()
                .tabItem {
                    Label("Alerts", systemImage: "bell")
                }
            
            builder.profileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
        .tint(.green)
    }
}

#Preview {
    let interactor = CoreInteractor(container: DevPreview.shared.container)
    CoreBuilder(interactor: interactor)
        .tabBarView()
        .previewEnvironment()
}
