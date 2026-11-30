//
//  ProductRepository.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

// MARK: Why do we need a Repository?
/**
 
 Imagine your ProductsViewModel wants to fetch products
 it could directly call:
 
 let response = try await apiClient.get("products")
 
 But there's a problem -: Your ViewModel now needs to know about networking and API implementation details.
 
 What happens when you later introduce swiftData?
 
 What happens when you want to retrieve products offline?
 
 You don't want your ViewModel to know all these details
 
 Instead, we introduce a Repository
 
 Think of it as n intermediary between the application and its data source
 
 ProductsViewModel -> ProductRepository -> APIClient(remote) or SwiftData(Local Data)
 */

import Foundation

/// A Protocol defines a contract
/// In this case, we're saying: Any type that claims to be a ProductRepository must provide a function call fetchProducts()
/// That function must:
/// 1. Run asynchronously
/// 2. Be capable of throwing errors
/// 3. Rerturn an array of Products
protocol ProductRepository {
    func fetchProducts() async throws -> [Product]
}
