//
//  ShopFlowApp.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

import SwiftUI
//import SwiftData

@main
struct ShopFlowApp: App {
//    var sharedModelContainer: ModelContainer = {
//        let schema = Schema([
//            Item.self,
//        ])
//        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
//
//        do {
//            return try ModelContainer(for: schema, configurations: [modelConfiguration])
//        } catch {
//            fatalError("Could not create ModelContainer: \(error)")
//        }
//    }()
    
    private let apiClient = APIClient()
    var body: some Scene {
        
        WindowGroup {
            ProductsView(viewModel: ProductsViewModel(repository: DefaultProductRepository(apiClient: apiClient)))
        }
       // .modelContainer(sharedModelContainer)
    }
}
