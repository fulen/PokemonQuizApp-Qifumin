//
//  DetailViewModel.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/30.
//

import Foundation
import Combine

@MainActor
class DetailViewModel: ObservableObject {
    @Published var detail: PokemonDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let pokemonName: String
    private let service: PokemonServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    init(pokemonName: String, service: PokemonServiceProtocol = PokemonService.shared) {
        self.pokemonName = pokemonName
        self.service = service
    }
    
    // MARK: - Public Methods
    func loadDetail() {
        Task {
            await load()
        }
    }
    
    // MARK: - Private Methods
    private func load() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let pokemonDetail = try await service.getPokemonDetail(name: pokemonName)
            detail = pokemonDetail
        } catch {
            errorMessage = "Failed to load Pokémon details. Please try again."
            print("DetailViewModel Error: \(error)")
        }
        
        isLoading = false
    }
}
