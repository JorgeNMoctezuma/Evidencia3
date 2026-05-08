//
//  Product.swift
//  Ev3Final
//
//  Created by Alumno on 05/05/26.
//


import SwiftUI

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
}

class CartStore: ObservableObject {
    @Published var items: [Product] = []
}

struct MagicStoreView: View {
    @StateObject var cart = CartStore()

    let products = [
        Product(name: "Varita", price: 100),
        Product(name: "Poción", price: 250)
    ]

    var body: some View {
        VStack {
            List(products) { product in
                Button(product.name) {
                    cart.items.append(product)
                }
            }

            NavigationLink("Ver carrito") {
                List(cart.items) { Text($0.name) }
            }
        }
        .navigationTitle("Tienda Mágica")
    }
}