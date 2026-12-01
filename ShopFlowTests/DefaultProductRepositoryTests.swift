//
//  DefaultProductRepositoryTests.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 30/11/2026.
//

import XCTest
@testable import ShopFlow

final class DefaultProductRepositoryTests: XCTestCase {
    @MainActor
    func testFetchProductsReturnProducts() async throws {
        // arrange: prepare our sample product
        
        let product = Product(
            id: 1,
            title: "iPhone",
            description: "Apple SmartPhone",
            category: "smartphones",
            price: 999,
            discountPercentage: 10,
            rating: 4.5,
            stock: 20,
            brand: "Apple",
            thumbnail: "https://example.com/iphone.png")
        
        let productResponse = ProductResponse(
            products: [product],
            total: 1,
            skip: 0,
            limit: 30
        )
        
        let jsonData = try JSONEncoder().encode(productResponse)
        
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        
        let session = URLSession(configuration: configuration)
        
        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
            
            return (response, jsonData)
        }
        
        defer {
            MockURLProtocol.requestHandler = nil 
        }
        
        // Arrange: Create the repository
        
        let apiClient = APIClient(session: session, baseURL: URL(string: "https://example.com")!)
        let repository = DefaultProductRepository(apiClient: apiClient)
        
        // Act: Fetch products
        let products = try await repository.fetchProducts()
        
        // Assert: Verify the results
        XCTAssertEqual(products.count, 1)
        XCTAssertEqual(products.first?.title, "iPhone")
        XCTAssertEqual(products.first?.price, 999)
    }
}
