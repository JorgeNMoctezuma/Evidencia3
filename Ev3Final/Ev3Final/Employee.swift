//
//  Employee.swift
//  Ev3Final
//
//  Created by Alumno on 05/05/26.
//


import SwiftUI

struct Employee: Identifiable {
    let id = UUID()
    var name: String
}

class EmployeeStore: ObservableObject {
    @Published var employees: [Employee] = []
}

struct EmployeeView: View {
    @StateObject var store = EmployeeStore()
    @State private var name = ""

    var body: some View {
        VStack {
            HStack {
                TextField("Nombre", text: $name)
                Button("Agregar") {
                    store.employees.append(Employee(name: name))
                    name = ""
                }
            }

            List(store.employees) { emp in
                Text(emp.name)
            }
        }
        .navigationTitle("Empleados")
    }
}