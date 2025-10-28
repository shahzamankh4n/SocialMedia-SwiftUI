//
//  CoreDataManager.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//


import SwiftUI
import CoreData
import CoreLocation


class CoreDataManager: ObservableObject {
    
    static let shared = CoreDataManager()
    
    @Published var posts: [Post] = []
    @Published var comments: [Comment] = []
    
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    init() {
        container = NSPersistentContainer(name: "SocialMediaDemo")
        container.loadPersistentStores { _, error in
            if let error = error {
                print("Error loading CoreData: \(error.localizedDescription)")
            }
        }
        context = container.viewContext
        posts = fetchPosts()
    }
    
    // MARK: Create Post
    func createPost(image: UIImage, locationName: String, coordinate: CLLocationCoordinate2D) {
        let newPost = Post(context: context)
        newPost.id = UUID()
        newPost.imageData = image.jpegData(compressionQuality: 0.8)
        newPost.locationName = locationName
        newPost.latitude = coordinate.latitude
        newPost.longitude = coordinate.longitude
        newPost.dscriptions = postDescriptions.randomElement()
        newPost.createdAt = Date()
        newPost.isLiked = false
        do {
            try context.save()
            posts = fetchPosts()
            print("✅ Post Saved Successfully")
        } catch {
            print("❌ Failed to save post:", error.localizedDescription)
        }
    }
    
    
    func postCommentWith(with commentText: String, currentPost: Post) {
        let newComment = Comment(context: context)
        newComment.id = currentPost.id
        newComment.text = commentText
       // newComment.parentPost = currentPost
        do {
            try context.save()
            comments = fetchComments(with: currentPost)
            print("✅ Comment Saved Successfully")
        } catch {
            print("❌ Failed to save comment:", error.localizedDescription)
        }
    }
    
    
    // MARK: Save Post
    func save() {
        if context.hasChanges {
            do {
                try context.save()
                
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
    // MARK: Fetch All Posts
    func fetchPosts() -> [Post] {
        let request: NSFetchRequest<Post> = Post.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Post.createdAt, ascending: false)]
        
        do {
            return try context.fetch(request)
        } catch {
            print("❌ Failed to fetch posts:", error.localizedDescription)
            return []
        }
    }
    
    func fetchComments(with post: Post?) -> [Comment] {
        let request: NSFetchRequest<Comment> = Comment.fetchRequest()
        if let post = post {
            request.predicate = NSPredicate(format: "parentPost == %@", post)
            do {
                return try context.fetch(request)
            } catch {
                print("❌ Failed to fetch posts:", error.localizedDescription)
                return []
            }
        } else {
            return []
        }
    }
}
