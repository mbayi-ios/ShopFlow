
//
//  Untitled.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 30/11/2026.
//

import Foundation
@testable import ShopFlow

struct MockProductRepository: ProductRepository {
    var products: [Product] = []
    var shouldThrowError = false
    
    func fetchProducts() async throws -> [Product] {
        if shouldThrowError {
            throw NSError(
                domain: "TestError",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey: "Something went wrong"
                ]
            )
        }
        
        return products
    }
}
