import SwiftUI

struct Nota: Identifiable {
    let id = UUID()
    let titulo: String
    let preview: String
    let color: Color
}

extension AnyTransition {
    static var deslizar: AnyTransition {
        .asymmetric(
            insertion: .move(edge: .trailing).combined(with: .opacity),
            removal: .move(edge: .leading).combined(with: .opacity)
        )
    }
}

struct NotaRow: View {
    let nota: Nota
    let animacionActiva: Bool
    @State private var seleccionada = false

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "doc.text")
                .font(.title2)
                .foregroundStyle(seleccionada ? .white : nota.color)
                .padding(8)
                .background(seleccionada ? nota.color : nota.color.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .rotationEffect(.degrees(animacionActiva ? (seleccionada ? 15 : 0) : 0))
                .scaleEffect(animacionActiva ? (seleccionada ? 1.3 : 1) : 1)
                .animation(animacionActiva ? .spring(dampingFraction: 0.5) : nil, value: seleccionada)

            VStack(alignment: .leading, spacing: 2) {
                Text(nota.titulo)
                    .font(.headline)
                    .foregroundStyle(seleccionada ? nota.color : .primary)
                Text(nota.preview)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(seleccionada ? nota.color : .secondary)
                .rotationEffect(.degrees(animacionActiva ? (seleccionada ? 90 : 0) : 0))
                .animation(animacionActiva ? .spring(dampingFraction: 0.6) : nil, value: seleccionada)
        }
        .padding()
        .background(seleccionada ? nota.color.opacity(0.08) : Color.clear)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .animation(animacionActiva ? .easeInOut(duration: 0.2) : nil, value: seleccionada)
        .contentShape(Rectangle())
        .onTapGesture {
            if animacionActiva {
                withAnimation(.spring(dampingFraction: 0.5)) {
                    seleccionada.toggle()
                }
            } else {
                seleccionada.toggle()
            }
        }
    }
}

struct NotasView: View {
    @Binding var animacionActiva: Bool
    @State private var mostrarNotas = false

    let notas = [
        Nota(titulo: "Lista de compras", preview: "Leche, pan, huevos...", color: .blue),
        Nota(titulo: "Ideas del proyecto", preview: "Mejorar la UI con...", color: .green),
        Nota(titulo: "Recordatorios", preview: "Llamar al médico...", color: .orange),
        Nota(titulo: "Recetas favoritas", preview: "Pasta, ensalada...", color: .pink),
        Nota(titulo: "Libros pendientes", preview: "El principito...", color: .purple)
    ]

    var body: some View {
        NavigationStack {
            VStack {
                Button {
                    if animacionActiva {
                        withAnimation(.spring(dampingFraction: 0.6)) {
                            mostrarNotas.toggle()
                        }
                    } else {
                        mostrarNotas.toggle()
                    }
                } label: {
                    Label(
                        mostrarNotas ? "Ocultar notas" : "Mostrar notas",
                        systemImage: mostrarNotas ? "eye.slash" : "eye"
                    )
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .scaleEffect(animacionActiva ? (mostrarNotas ? 1.05 : 1) : 1)
                    .animation(animacionActiva ? .spring() : nil, value: mostrarNotas)
                }
                .padding(.horizontal)

                if mostrarNotas {
                    List(notas) { nota in
                        NotaRow(nota: nota, animacionActiva: animacionActiva)
                            .listRowInsets(EdgeInsets())
                    }
                    .listStyle(.plain)
                    .transition(animacionActiva ? .deslizar : .identity)
                }

                Spacer()
            }
            .navigationTitle("Mis notas")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        if animacionActiva {
                            withAnimation(.spring()) {
                                mostrarNotas = true
                            }
                        } else {
                            mostrarNotas = true
                        }
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}

#Preview {
    NotasView(animacionActiva: .constant(true))
}
