//
//  FormView.swift
//  Ev3Final
//
//  Created by Alumno on 05/05/26.
//


import SwiftUI

struct FormView: View {
    @State private var name = ""
    @State private var age = ""
    @State private var color = ""
    @State private var message = ""

    var body: some View {
        Form {
            TextField("Nombre", text: $name)
            TextField("Edad", text: $age)
            TextField("Color favorito", text: $color)

            Button("Enviar") {
                message = "Hola \(name), tienes \(age) años y te gusta \(color)"
            }

            Text(message)
        }
        .navigationTitle("Formulario")
    }
}