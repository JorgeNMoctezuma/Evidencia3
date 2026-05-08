import SwiftUI

struct ColorView: View {
    
    @State private var color: Color = .gray
    @State private var opacidad: Double = 1.0
    
    let colores: [Color] = [.red, .blue, .green, .purple, .orange, .pink, .yellow]
    
    var body: some View {
        VStack(spacing: 25) {
            
            Text("Editor de Color")
                .font(.title)
                .bold()
            
            Circle()
                .fill(color)
                .frame(width: 180, height: 180)
                .opacity(opacidad)
                .animation(.easeInOut(duration: 0.3), value: color)
            
            Text("Opacidad: \(String(format: "%.2f", opacidad))")
                .font(.subheadline)
            
            Slider(value: $opacidad, in: 0...1)
                .padding(.horizontal)
            
            // Botones de colores base
            HStack {
                Button("Rojo") { color = .red }
                Button("Azul") { color = .blue }
                Button("Verde") { color = .green }
            }
            .buttonStyle(.bordered)
            
            // Color aleatorio
            Button {
                color = colores.randomElement()!
            } label: {
                Label("Color Aleatorio", systemImage: "shuffle")
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Colores")
    }
}
