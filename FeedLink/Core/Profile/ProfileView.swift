import SwiftUI

struct ProfileView: View {
    @Bindable var viewModel: ProfileViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        
                        // Header section
                        VStack(spacing: 12) {
                            ZStack {
                                Circle()
                                    .fill(Color.green.opacity(0.15))
                                    .frame(width: 80, height: 80)
                                Text(viewModel.initials)
                                    .font(.title)
                                    .bold()
                                    .foregroundColor(.green)
                            }
                            
                            VStack(spacing: 4) {
                                Text(viewModel.userName)
                                    .font(.title2)
                                    .bold()
                                
                                HStack(spacing: 8) {
                                    if viewModel.isDonor {
                                        Text("Donor")
                                            .font(.caption)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(Color.gray.opacity(0.15))
                                            .cornerRadius(12)
                                    }
                                    
                                    if viewModel.isVerified {
                                        HStack(spacing: 4) {
                                            Image(systemName: "checkmark.shield")
                                            Text("Verified")
                                        }
                                        .font(.caption)
                                        .foregroundColor(.green)
                                    }
                                }
                                
                                Text(viewModel.userEmail)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .padding(.top, 4)
                            }
                        }
                        .padding(.top, 24)
                        
                        // Stats section
                        HStack(spacing: 16) {
                            ProfileStatCard(value: "\(viewModel.listingsCount)", title: "Listings")
                            ProfileStatCard(value: "\(viewModel.kgDonated)", title: "kg Donated")
                        }
                        .padding(.horizontal)
                        
                        // Settings sections
                        VStack(alignment: .leading, spacing: 20) {
                            
                            SettingsSection(title: "ACCOUNT") {
                                SettingsRow(icon: "person", title: "Edit Profile")
                                SettingsRow(icon: "lock", title: "Change Password")
                                SettingsRow(icon: "phone", title: "Phone Number")
                            }
                            
                            SettingsSection(title: "PREFERENCES") {
                                SettingsRow(icon: "bell", title: "Notification Settings")
                                SettingsRow(icon: "mappin.circle", title: "Location Radius")
                            }
                            
                            SettingsSection(title: "SUPPORT") {
                                SettingsRow(icon: "questionmark.circle", title: "Help Center")
                                
                                Button(action: {
                                    viewModel.onLogoutPress()
                                }) {
                                    HStack {
                                        Image(systemName: "rectangle.portrait.and.arrow.right")
                                            .foregroundColor(.red)
                                        Text("Logout")
                                            .foregroundColor(.red)
                                        Spacer()
                                    }
                                    .padding()
                                    .background(Color(.systemBackground))
                                }
                            }
                        }
                        .padding(.horizontal)
                        
                        Spacer().frame(height: 80) // TabBar safe area
                    }
                }
            }
        }
    }
}

struct ProfileStatCard: View {
    let value: String
    let title: String
    
    var body: some View {
        VStack(spacing: 8) {
            Text(value)
                .font(.title)
                .bold()
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.leading, 4)
            
            VStack(spacing: 0) {
                content
            }
            .background(Color(.systemBackground))
            .cornerRadius(16)
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(.gray)
                .frame(width: 24)
            
            Text(title)
                .foregroundColor(.primary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        Divider().padding(.leading, 56)
    }
}

#Preview {
    let interactor = CoreInteractor(container: DevPreview.shared.container)
    CoreBuilder(interactor: interactor)
        .profileView()
        .previewEnvironment()
}
