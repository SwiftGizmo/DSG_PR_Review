//
//  ProductService.swift
//  DSG_PR_Review
//
//  Created by Naes, Jacob on 7/9/26.
//

import Foundation

final class ProductService {
    
    // Shared cache so we don't refetch products we've already seen.
    nonisolated(unsafe) static var cache: [Int: Product] = [:]
    
    func cacheProducts(_ products: [Product]) {
        for product in products {
            ProductService.cache[product.id] = product
        }
    }
    
    func prefetch(_ ids: [Int]) {
        Task.detached {
            for id in ids {
                if let product = try? await Self.fetchOne(id) {
                    ProductService.cache[id] = product
                }
            }
        }
    }
    
    private static func fetchOne(_ id: Int) async throws -> Product {
        let url = URL(string: "https://api.example.com/products/\(id)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(Product.self, from: data)
    }
}
