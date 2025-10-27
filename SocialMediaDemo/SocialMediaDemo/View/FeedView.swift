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
    // Sample data (tu later Firebase ya API se load kar sakta hai)
    @State private var posts: [Post] = []
    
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
            
            .onAppear {
                posts = CoreDataManager.shared.fetchPosts()
            }
        }
        TabBarView()
    }
}



#Preview {
    FeedView()
}
