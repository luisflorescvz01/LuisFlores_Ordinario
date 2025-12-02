//
//  File.swift
//  LuisFlores_Ordinario2
//
//  Created by win603 on 01/12/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CharactersViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Cargando personajes...")
                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 16) {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.system(size: 50))
                            .foregroundColor(.red)
                        Text(error)
                            .multilineTextAlignment(.center)
                        Button("Reintentar") {
                            Task {
                                await viewModel.fetchCharacters()
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else {
                    List(viewModel.characters) { character in
                        NavigationLink(destination: DetailView(character: character)) {
                            CharacterRow(character: character)
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Listado de Personajes")
            .task {
                await viewModel.fetchCharacters()
            }
            .refreshable {
                await viewModel.fetchCharacters()
            }
        }
    }
}

#Preview {
    ContentView()
}
