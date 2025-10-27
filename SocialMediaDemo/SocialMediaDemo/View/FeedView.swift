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
    
    @State private var posts: [Post] = CoreDataManager.shared.posts
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 10) {
                    ForEach($posts) { posts in
                        PostCardView(post: posts.wrappedValue)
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
