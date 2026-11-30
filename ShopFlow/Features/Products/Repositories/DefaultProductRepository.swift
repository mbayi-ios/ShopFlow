//
//  DefaultProductRepository.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

import Foundation

/// Conforming to the protocol
struct DefaultProductRepository: ProductRepository {
    /// Dependency Injection: The repository needs an APIClient to communicate with the server. We inject it through initializer
    /// This means we dont create the APIClient inside the repository
    /// This is useful, when testing, we cna provide a different implementation or a mock dependency
    private let apiClient: APIClient
    
    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }
    
    func fetchProducts() async throws -> [Product] {
        /// fetching products: If fetches the JSON and decodes it into ProductResponse
        let response: ProductResponse = try await apiClient.get("products")
        
        return response.products
    }
}
