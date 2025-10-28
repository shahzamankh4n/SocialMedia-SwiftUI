//
//  SocialMediaDemoApp.swift
//  SocialMediaDemo
//
//  Created by Shahzaman Khan on 27/10/25.
//

import SwiftUI

@main
struct SocialMediaDemoApp: App {
    @ObservedObject var persistenceController = CoreDataManager.shared

    var body: some Scene {
        WindowGroup {
            FeedView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
