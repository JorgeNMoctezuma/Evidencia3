import SwiftUI

struct GameView: View {
    
    enum Opcion: String, CaseIterable {
        case piedra = "✊ Piedra"
        case papel = "✋ Papel"
        case tijera = "✌️ Tijera"
    }
    
    @State private var eleccionUsuario: Opcion?
    @State private var eleccionCPU: Opcion?
    @State private var resultado = ""
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Piedra, Papel o Tijera")
                .font(.title)
                .bold()
            
            Text(resultado)
                .font(.largeTitle)
                .padding()
            
            if let usuario = eleccionUsuario {
                Text("Tú: \(usuario.rawValue)")
            }
            
            if let cpu = eleccionCPU {
                Text("CPU: \(cpu.rawValue)")
            }
            
            HStack(spacing: 15) {
                ForEach(Opcion.allCases, id: \.self) { opcion in
                    Button(opcion.rawValue) {
                        jugar(usuario: opcion)
                    }
                }
            }
        }
        .padding()
        .navigationTitle("Juego")
    }
    
    func jugar(usuario: Opcion) {
        eleccionUsuario = usuario
        eleccionCPU = Opcion.allCases.randomElement()
        
        guard let cpu = eleccionCPU else { return }
        
        if usuario == cpu {
            resultado = "Empate 🤝"
        } else if gana(usuario, cpu) {
            resultado = "¡Ganaste 🎉"
        } else {
            resultado = "Perdiste 😅"
        }
    }
    
    func gana(_ usuario: Opcion, _ cpu: Opcion) -> Bool {
        switch (usuario, cpu) {
        case (.piedra, .tijera),
             (.papel, .piedra),
             (.tijera, .papel):
            return true
        default:
            return false
        }
    }
}
