//
//  ProductDetailsView.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 01/12/2026.
//

import SwiftUI

struct ProductDetailsView: View {
    
    let product: Product
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20){
                AsyncImage(url: URL(string: product.thumbnail)) { image in
                    image
                       .resizable()
                       .aspectRatio(contentMode: .fit)
                } placeholder: {
                    ProgressView()
                }
                .frame(maxWidth: .infinity)
                .frame(height: 280)
                .background(Color.gray.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                
                // Product information
                VStack(alignment: .leading, spacing:  10) {
                    Text(product.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    if let brand = product.brand {
                        Text(brand)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    
                    Text(product.category.capitalized)
                        .font(.caption)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())
                    
                    HStack {
                        Text("$\(product.price, specifier: "%.2f")")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text("\(product.discountPercentage, specifier: "%.1f") OFF")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundStyle(.green)
                    }
                    
                    // Rating
                    HStack {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        
                        Text("\(product.rating, specifier: "%.1f")")
                            
                        Text("(\(product.stock) in Stock)")
                            .foregroundStyle(.secondary)
                    }
                    
                    Divider()
                    
                    Text("Description")
                        .font(.headline)
                    
                    Text(product.description)
                        .foregroundStyle(.secondary)
                }
                
                // Add To cart
                Button {
                    print("Added \(product.title) to cart")
                } label: {
                    Text("Add to Cart")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                
            }
            .padding()
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ProductDetailsView(product: Product(id: 1, title: "This is the best phone", description: "Apple Phone", category: "phone", price: 000, discountPercentage: 50, rating: 40, stock: 4, brand: "Apple Products", thumbnail: "https://twixt.co.ke/wp-content/uploads/2024/08/apple-iphone-14-3.jpg"))
}
