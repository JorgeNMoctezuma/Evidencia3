//
//  Task.swift
//  Ev3Final
//
//  Created by Alumno on 05/05/26.
//


import SwiftUI

struct Task: Identifiable {
    let id = UUID()
    var title: String
}

struct TasksView: View {
    @State private var tasks: [Task] = []
    @State private var text = ""

    var body: some View {
        VStack {
            HStack {
                TextField("Nueva tarea", text: $text)
                Button("+") {
                    tasks.append(Task(title: text))
                    text = ""
                }
            }

            List(tasks) { task in
                Text(task.title)
            }
        }
        .navigationTitle("Tareas")
    }
}