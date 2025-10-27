//
//  CommentView.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//

import SwiftUI

struct Comment: Identifiable {
    let id = UUID()
    let username: String
    let text: String
}

struct CommentSheetView: View {
    @State private var newComment = ""
    @State private var comments: [Comment] = [
        Comment(username: "Rahul", text: "Amazing click 🔥"),
        Comment(username: "Maya", text: "Beautiful place 😍")
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // 🏷️ TextField at top (for new comment)
            HStack {
                TextField("Add a comment...", text: $newComment)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
                
                Button("Post") {
                    if !newComment.isEmpty {
                        let new = Comment(username: "You", text: newComment)
                        comments.append(new)
                        newComment = ""
                    }
                }
                .padding(.trailing)
            }
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            
            Divider()
            
            // 💬 List of all comments
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    ForEach(comments) { comment in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(comment.username)
                                .font(.caption)
                                .fontWeight(.semibold)
                            Text(comment.text)
                                .font(.body)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical, 10)
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }
}
