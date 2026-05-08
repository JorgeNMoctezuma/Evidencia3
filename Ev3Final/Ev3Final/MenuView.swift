//
//  MenuView.swift
//  Ev3Final
//
//  Created by Alumno on 05/05/26.
//
import SwiftUI

struct MenuView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Formulario") { FormView() }
                NavigationLink("Colores") { ColorView() }
                NavigationLink("Juego") { GameView() }
                NavigationLink("Tareas") { TasksView() }
                NavigationLink("Ciclo de Vida") { LifeCycleView() }
                NavigationLink("Zapatería") { ShoeStoreView() }
                NavigationLink("Tienda Mágica") { MagicStoreView() }
                NavigationLink("Empleados") { EmployeeView() }
            }
            .navigationTitle("App Multimódulo")
        }
    }
}
