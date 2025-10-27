//
//  CoreDataManager.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//


import SwiftUI
import CoreData
import CoreLocation


class CoreDataManager {
    static let shared = CoreDataManager()
    
    let container: NSPersistentContainer
    let context: NSManagedObjectContext
    
    init() {
        container = NSPersistentContainer(name: "SocialMediaDemo") // same as .xcdatamodeld file name
        container.loadPersistentStores { _, error in
            if let error = error {
                print("Error loading CoreData: \(error.localizedDescription)")
            }
        }
        context = container.viewContext
    }
    
    // MARK: Save Post
    func savePost(image: UIImage, locationName: String, coordinate: CLLocationCoordinate2D) {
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
            print("✅ Post Saved Successfully")
        } catch {
            print("❌ Failed to save post:", error.localizedDescription)
        }
    }
    
    
    func save() {
        do {
            try CoreDataManager.shared.context.save()
        } catch {
            print(error.localizedDescription)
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
}
