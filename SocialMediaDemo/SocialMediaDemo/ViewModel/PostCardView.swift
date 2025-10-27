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
    @ObservedObject var post: Post
    @State private var showCommentSheet = false
    @State private var commentText = ""
    
    var body: some View {
        
        VStack(spacing: -5) {
        // Image
            
            if let data = post.imageData,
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
            Text(post.locationName ?? "Unkown")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            // Description
            Text(post.dscriptions ?? "N/A")
                .font(.body)
                .fontWeight(.medium)
            
            // Action buttons
            HStack(alignment: .firstTextBaseline, spacing: 20) {
                // Like Button
                Button {
                    post.isLiked.toggle()
                    CoreDataManager.shared.save()
                } label: {
                    Image(systemName: post.isLiked ? "heart.fill" : "heart")
                        .font(.system(size: 22))
                        .foregroundColor(post.isLiked ? .red : .primary)
                }
                
                // Comment Button
                Button {
                    withAnimation {
                        showCommentSheet.toggle()
                        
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
            CommentSheetView()
        }
    
        .padding(12)
        .background(Color(.systemBackground))
        .cornerRadius(8)
        .shadow(radius: 0)
       }
    }
}

