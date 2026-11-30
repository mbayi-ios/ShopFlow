//
//  ProductResponse.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

/*
 {
     "products": [],
     "total": 194,
     "skip": 0,
     "limit": 30
 }
 
 func fetchProducts() async throws -> ProductResponse {
 
 }
 
 let response  = try await fetchProducts()
 
 Three things to understand
 async - This function performs asynchronous work
 throws - the function can fail and report an error
 -> ProductResponse: If succefful, it returns a ProductResponse
 
 */

import Foundation
struct ProductResponse: Codable {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}
