//
//  PostCardView.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//

import SwiftUI
import CoreData

// MARK: - Post Card View
struct PostCardView: View {
    
    @State var currentPost: Post
    @State private var showCommentSheet = false
    @State private var commentText = ""
    @ObservedObject var coredata = CoreDataManager.shared
    
    var body: some View {
        
        VStack(spacing: -5) {
        // Image
            if let data = currentPost.imageData,
               let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 250)
                    .clipped()
                    .cornerRadius(8)
                    .padding(1)
            }
        
        VStack(alignment: .leading, spacing: 5) {
            // Location
            Text(currentPost.locationName ?? "Unkown")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            // Description
            Text(currentPost.dscriptions ?? "N/A")
                .font(.body)
                .fontWeight(.medium)
            
            // Action buttons
            HStack(alignment: .firstTextBaseline, spacing: 20) {
                // Like Button
                Button {
                    currentPost.isLiked.toggle()
                    coredata.save()
                } label: {
                    Image(systemName: currentPost.isLiked ? "heart.fill" : "heart")
                        .font(.system(size: 22))
                        .foregroundColor(currentPost.isLiked ? .red : .primary)
                }
                
                // Comment Button
                Button {
                    withAnimation {
                        showCommentSheet = true
              
                    }
                } label: {
                    Image(systemName: "bubble.right")
                        .font(.system(size: 22))
                }
                
                // Share Button (Simulate share)
                Button {
                    print("Post shared successfully!")
                } label: {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 22))
                        .foregroundColor(.primary)
                }
                
                Spacer()
            }
            .padding(.top, 5)
            .foregroundColor(.primary)
            
        }
            
        .sheet(isPresented: $showCommentSheet) {
            CommentSheetView(post: currentPost)
        }
    
        .padding(12)
        .background(Color(.systemBackground))
        .cornerRadius(2)
        .shadow(radius: 0)
       }
    }
}

