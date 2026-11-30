//
//  Product.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 29/11/2026.
//

/*
 {
 "id": 1,
 "title": "Essence Mascara Lash Princess",
 "description": "The Essence Mascara...",
 "category": "beauty",
 "price": 9.99,
 "discountPercentage": 10.48,
 "rating": 2.56,
 "stock": 99,
 "brand": "Essence",
 "thumbnail": "https://cdn.dummyjson.com/..."
 }
 
 Codable - this a comnibination of two protocols
 Decodable - Convert external data (such JSON) into switft Object
 Encodable - Convert Swift Object into external formats such as JSON
 
 For example
 
 let product = try JSONDecoder().decode(Product.self, from: data)
 */

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let brand: String?
    let thumbnail: String
}
