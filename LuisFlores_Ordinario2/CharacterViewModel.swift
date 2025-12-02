//
//  CharacterViewModel.swift
//  LuisFlores_Ordinario2
//
//  Created by win603 on 01/12/25.
//

import Foundation

@MainActor
class CharactersViewModel: ObservableObject {
    @Published var characters: [Character] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func fetchCharacters() async {
        isLoading = true
        errorMessage = nil
        
        guard let url = URL(string: "https://www.demonslayer-api.com/api/v1/characters?limit=150") else {
            errorMessage = "URL inválida"
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(CharacterResponse.self, from: data)
            characters = response.content
            isLoading = false
        } catch {
            errorMessage = "Error al cargar personajes: \(error.localizedDescription)"
            isLoading = false
        }
    }
}
