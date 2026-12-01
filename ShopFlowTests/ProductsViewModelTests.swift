//
//  ProductsViewModelTests.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 30/11/2026.
//

import XCTest
@testable import ShopFlow

final class ProductsViewModelTests: XCTestCase {
    @MainActor
    func testFetchProductsSuccessfullyUpdatesProducts() async  {
        // Arrange
        let sampleProduct = Product(
            id: 1,
            title: "iPhone",
            description: "Apple smartphone",
            category: "smartphones",
            price: 999,
            discountPercentage: 10,
            rating: 4.5,
            stock: 20,
            brand: "Apple",
            thumbnail: "https://example.com/iphone.png")
        
        let repository = MockProductRepository(products: [sampleProduct])
        let viewModel = ProductsViewModel(repository: repository)
        
        // Act
        await viewModel.fetchProducts()
        
        // Assert
        let productCount = viewModel.products.count
        let productTitle = viewModel.products.first?.title
        let loadingState = viewModel.isLoading
        let error = viewModel.errorMessage
        
        XCTAssertEqual(productCount, 1)
        XCTAssertEqual(productTitle, "iPhone")
        XCTAssertFalse(loadingState)
        XCTAssertNil(error)
    }
    
    @MainActor
    func testFetchProductsFailureUpdatesErrorMessage() async {
        // Arrange
        let repository = MockProductRepository(shouldThrowError: true)
        let viewModel = ProductsViewModel(repository: repository)
        
        // Act
        await viewModel.fetchProducts()
        
        // Assert
        let error = viewModel.errorMessage
        let loadingState = viewModel.isLoading
        let prouctCount = viewModel.products.count
        
        XCTAssertEqual(error, "Something went wrong")
        XCTAssertFalse(loadingState)
        XCTAssertEqual(prouctCount, 0)
    }
}
