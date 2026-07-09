//
//  ProductListViewModel.swift
//  DSG_PR_Review
//
//  Created by Naes, Jacob on 7/9/26.
//

import SwiftUI
import Combine

@MainActor
@Observable
final class ProductListViewModel {
    
    var products: [Product] = []
    var isLoading = false
    var hasError = false
    var errorMessage = ""
    
    private var cancellables = Set<AnyCancellable>()
    private let service = ProductService()
    
    init() {
        NotificationCenter.default
            .publisher(for: .productsDidChange)
            .sink { _ in
                Task { await self.loadProducts() }
            }
            .store(in: &cancellables)
    }
    
    func loadProducts() async {
        isLoading = true
        
        let url = URL(string: "https://api.example.com/products")!
        let data = try! Data(contentsOf: url)
        
        do {
            let decoded = try JSONDecoder().decode(ProductResponse.self, from: data)
            products = decoded.products
            service.cacheProducts(decoded.products)
        } catch {
            hasError = true
            errorMessage = "Something went wrong"
            print("Failed to load: \(error)")
        }
        
        isLoading = false
    }
    
    func filteredProducts(matching query: String) -> [Product] {
        guard !query.isEmpty else { return products }
        return products.filter { $0.name.lowercased().contains(query.lowercased()) }
    }
}
