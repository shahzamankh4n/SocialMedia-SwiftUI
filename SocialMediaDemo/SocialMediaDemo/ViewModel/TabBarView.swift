//
//  TabBarView.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//

import SwiftUI
import CoreLocation

struct TabBarView: View {
    
    @State private var selectedTab: Tab = .home
    
    @State private var showImagePicker = false
    @State private var showLocationPicker = false
    
    @State private var selectedImage: UIImage?
    @State private var userCoordinate: CLLocationCoordinate2D?
    
    @State private var userLocationAddress: String?
    @State private var showCommentSheet = false
    @ObservedObject var coredata = CoreDataManager.shared
    
    @StateObject private var locationManager = LocationManager()
    
    var body: some View {
        VStack {

            HStack {
                ForEach(Tab.allCases, id: \.self) { tab in
                    Spacer()
                    
                    Button {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                            selectedTab = tab
                            locationManager.manager.startUpdatingLocation()
                            if tab == .post {
                                showImagePicker = true
                                showLocationPicker = true
                            }
                            
                        }
                    } label: {
                        VStack {
                            Image(systemName: tab.rawValue)
                                .font(tab == .post ? .system(size: 30) : .system(size: 22))
                                .foregroundColor(selectedTab == tab ? .primary : .gray)
                                .scaleEffect(selectedTab == tab ? 1.2 : 1.0)
                                .shadow(color: selectedTab == tab ? .black.opacity(0.2) : .clear, radius: 5, x: 0, y: 2)
                            
                            if tab != .post {
                                Circle()
                                    .fill(selectedTab == tab ? Color.primary : Color.clear)
                                    .frame(width: 5, height: 5)
                                    .offset(y: 4)
                            }
                        }
                    }
                    
                    Spacer()
                }
            }
            
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $selectedImage)
            }
            
                .sheet(isPresented: $showLocationPicker) {
                    LocationPickerView { address, coordinate in
                        userLocationAddress = address
                        userCoordinate = coordinate
                        
                        if let image = selectedImage, let location = userLocationAddress {
                            
                            CoreDataManager.shared.createPost(image: image, locationName: location, coordinate: coordinate)
                            
                            print("Address:", userLocationAddress ?? "Unknown")
                            selectedTab = .home
                            selectedImage = nil
                            userLocationAddress = nil
                        }
                    }
                }
            

            .padding(.vertical, 10)
            .background(
                Color(UIColor.systemBackground)
                    .ignoresSafeArea(edges: .bottom)
                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: -2)
            )        }
    }
}

#Preview {
    TabBarView()
}

