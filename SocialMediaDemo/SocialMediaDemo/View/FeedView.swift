//
//  FeedView.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//

import SwiftUI
import CoreData



// MARK: - Main Feed View
struct FeedView: View {
    
    @ObservedObject var coredata = CoreDataManager.shared
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 10) {
                    ForEach($coredata.posts) { post in
                        PostCardView(currentPost: post.wrappedValue)
                    }
                }
            }
            .navigationTitle("Feed")
        }
        // Automatically start location updates when view appears
        TabBarView()
    }
}



#Preview {
    FeedView()
}
