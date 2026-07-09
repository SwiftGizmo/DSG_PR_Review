//
//  Product.swift
//  DSG_PR_Review
//
//  Created by Naes, Jacob on 7/9/26.
//

import Foundation

struct Product: Identifiable, Decodable {
    let id: Int
    let name: String
    let priceCents: Int
    let imageURL: String
}

struct ProductResponse: Decodable {
    let products: [Product]
}

extension Notification.Name {
    static let productsDidChange = Notification.Name("productsDidChange")
}
