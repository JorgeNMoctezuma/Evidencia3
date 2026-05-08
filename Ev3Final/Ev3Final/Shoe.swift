//
//  Shoe.swift
//  Ev3Final
//
//  Created by Alumno on 05/05/26.
//


import SwiftUI

struct Shoe: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
}

let shoes = [
    Shoe(name: "Tenis", price: 899),
    Shoe(name: "Botas", price: 1299)
]

struct ShoeStoreView: View {
    var body: some View {
        List(shoes) { shoe in
            HStack {
                Text(shoe.name)
                Spacer()
                Text("$\(shoe.price)")
            }
        }
        .navigationTitle("Zapatería")
    }
}