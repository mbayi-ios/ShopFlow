//
//  ProductViewMOdel.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 30/11/2026.
//

/*
 What is a ViewModel?
 - View: Displays information
 - ViewModel: Manages screen state and application actions
 - Repository: Retrieves Data
 
 Imagine a  user Opens ShopFlow
 1. Are products loading?
 2. Have products loaded successfully
 3. Did something go wrong
 4. What proudcts should be displayed.
 
 - We dont want to put all these logic inside ProductView.swift. Instead, the ViewModel manages it.
 
 Understanding The Screen States:
 1. Loading State
 2. Success State
 3. Error State

 */

import Foundation

@MainActor // ensures that the ViewModel's isolated operations run on the main actor
@Observable // this tells siwft that changes to observable properties should be tracked
final class ProductsViewModel {
    private let repository: ProductRepository
    
    var products: [Product] = []
    var isLoading = false
    var errorMessage: String?
    
    init(repository: ProductRepository) {
        self.repository = repository
    }
    
    func fetchProducts() async {
        isLoading = true
        errorMessage = nil
        
        do {
            products = try await repository.fetchProducts()
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}
