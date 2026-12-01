//
//  ProductsView.swift
//  ShopFlow
//
//  Created by Ambrose Mbayi on 30/11/2026.
//

import SwiftUI

struct ProductsView : View {
    @State private var viewModel: ProductsViewModel
    
    init(viewModel: ProductsViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading products...")
                } else if let errorMessage = viewModel.errorMessage {
                    ContentUnavailableView("Something went wrong", systemImage: "exclamationmark.triangle", description: Text(errorMessage))
                } else {
                    productGrid
                }
            }
            .navigationTitle("ShopFlow")
        }
        .task {
            await viewModel.fetchProducts()
        }
    }
    
    private var productGrid: some View {
        ScrollView {
            LazyVGrid(
                columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 16) {
                    
                    ForEach(viewModel.products) { product in
                        NavigationLink {
                            ProductDetailsView(product: product)
                        }  label: {
                            VStack(alignment: .leading, spacing: 8) {
                                AsyncImage(url: URL(string: product.thumbnail)) { image in
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                } placeholder: {
                                    ProgressView()
                                }
                                .frame(height: 150)
                                .frame(maxWidth: .infinity)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                
                                Text(product.title)
                                    .font(.headline)
                                    .lineLimit(2)
                                
                                Text("$\(product.price, specifier: "%.2f")")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    
                }
                .padding()
        }
    }
}
