//
//  CommentView.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//

import SwiftUI
import CoreData
//struct Comment: Identifiable {
//    let id = UUID()
//    let username: String
//    let text: String
//}

struct CommentSheetView: View {
    @State private var newComment = ""
    @ObservedObject var coredata = CoreDataManager.shared
    @State private var comments: [Comment] = []
    @State var post: Post?
    
    var body: some View {
        VStack(spacing: 0) {
            // 🏷️ TextField at top (for new comment)
            HStack {
                TextField("Add a comment...", text: $newComment)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
                
                Button("Post") {
                    if !newComment.isEmpty, let post = post {
                        coredata.postCommentWith(with: newComment, currentPost: post)
                        comments = []
                        newComment = ""
                        comments = coredata.fetchComments(with: post)
                    }
                }
                .padding(.trailing)
            }
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            
            Divider()
            
            // List of all comments
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    ForEach(comments) { comment in
                        VStack(alignment: .leading, spacing: 4) {
                            Text("You")
                                .font(.caption)
                                .fontWeight(.semibold)
                            Text(comment.text ?? "N/A")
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
        
        .onAppear {
            if let currentPost = post {
                comments = coredata.fetchComments(with: currentPost)
            }
        }
    }
}
