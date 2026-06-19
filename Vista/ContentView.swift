import SwiftUI

struct PantallaInicial: View {
    @Binding var animacionActiva: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Spacer()

                Image(systemName: "figure.hiking")
                    .font(.system(size: 80))
                    .foregroundStyle(.blue)
                    .scaleEffect(animacionActiva ? 1.2 : 1.0)
                    .rotationEffect(.degrees(animacionActiva ? 0 : -20))
                    .opacity(animacionActiva ? 1.0 : 0.4)
                    .animation(
                        animacionActiva ? .spring(dampingFraction: 0.5).repeatForever(autoreverses: true) : .default,
                        value: animacionActiva
                    )

                Text("Hikes App")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text(animacionActiva ? "Animaciones activas" : "Animaciones desactivadas")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Button {
                    withAnimation(.spring(dampingFraction: 0.6)) {
                        animacionActiva.toggle()
                    }
                } label: {
                    Label(
                        animacionActiva ? "Desactivar animaciones" : "Activar animaciones",
                        systemImage: animacionActiva ? "pause.circle.fill" : "play.circle.fill"
                    )
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(animacionActiva ? Color.blue : Color.gray)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .scaleEffect(animacionActiva ? 1.05 : 1.0)
                    .animation(.spring(), value: animacionActiva)
                }
                .padding(.horizontal)

                Spacer()
            }
            .navigationTitle("Inicio")
        }
    }
}

struct HikesView: View {
    @Environment(ModelData.self) var modelData
    @Binding var animacionActiva: Bool
    @State private var mostrarLista = true

    var body: some View {
        NavigationStack {
            VStack {
                Button {
                    if animacionActiva {
                        withAnimation(.spring(dampingFraction: 0.6)) {
                            mostrarLista.toggle()
                        }
                    } else {
                        mostrarLista.toggle()
                    }
                } label: {
                    Label(
                        mostrarLista ? "Ocultar caminatas" : "Mostrar caminatas",
                        systemImage: mostrarLista ? "eye.slash" : "eye"
                    )
                    Image(systemName: "figure.hiking")
                        .font(.title2)
                        .foregroundStyle(.blue)
                        .padding(8)
                        .background(Color.blue.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .rotationEffect(.degrees(animacionActiva ? (mostrarLista ? 0 : -30) : 0))
                        .animation(animacionActiva ? .spring(dampingFraction: 0.5) : nil, value: mostrarLista)
                }
                .padding(.horizontal)

                if mostrarLista {
                    List {
                        ForEach(modelData.hikes) { hike in
                            NavigationLink {
                                HikeView(hike: hike)
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: "figure.hiking")
                                        .font(.title2)
                                        .foregroundStyle(.blue)
                                        .padding(8)
                                        .background(Color.blue.opacity(0.15))
                                        .clipShape(RoundedRectangle(cornerRadius: 8))
                                        .scaleEffect(animacionActiva ? 1.1 : 1.0)
                                        .animation(animacionActiva ? .spring() : nil, value: animacionActiva)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(hike.name)
                                            .font(.headline)
                                        Text(hike.distanceText)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                    }
                    .listStyle(.plain)
                    .transition(animacionActiva ? .moveAndFade : .identity)
                }
            }
            .navigationTitle("Hikes")
        }
    }
}

struct ContentView: View {
    @State private var animacionActiva = true

    var body: some View {
        TabView {
            PantallaInicial(animacionActiva: $animacionActiva)
                .tabItem {
                    Label("Inicio", systemImage: "house.fill")
                }

            NotasView(animacionActiva: $animacionActiva)
                .tabItem {
                    Label("Notas", systemImage: "note.text")
                }

            HikesView(animacionActiva: $animacionActiva)
                .tabItem {
                    Label("Hikes", systemImage: "figure.hiking")
                }
        }
    }
}

#Preview {
    ContentView()
        .environment(ModelData())
}
