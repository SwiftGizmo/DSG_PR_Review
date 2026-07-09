//
//  ProductListView.swift
//  DSG_PR_Review
//
//  Created by Naes, Jacob on 7/9/26.
//

import SwiftUI

struct ProductListView: View {
    
    @State private var viewModel = ProductListViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if viewModel.hasError {
                    Text(viewModel.errorMessage)
                } else {
                    List(viewModel.filteredProducts(matching: searchText)) { product in
                        HStack {
                            AsyncImage(url: URL(string: product.imageURL)!)
                                .frame(width: 60, height: 60)
                            
                            VStack(alignment: .leading) {
                                Text(product.name)
                                Text("$" + String(format: "%.2f", product.priceCents / 100))
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .searchable(text: $searchText)
            .navigationTitle("Products")
            .onAppear {
                Task {
                    await viewModel.loadProducts()
                }
            }
        }
    }
}
