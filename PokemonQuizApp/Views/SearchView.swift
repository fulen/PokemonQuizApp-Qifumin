//
//  SearchView.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/25.
//

import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                // 实时搜索
                TextField("Search Pokémon...", text: $viewModel.searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                // 列表
                List {
                    // 空状态
                    if viewModel.results.isEmpty && !viewModel.searchText.isEmpty && !viewModel.isLoading {
                        Text("No Pokémon found. Try another name.")
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.vertical, 20)
                    } else {
                        // 搜索结果
                        ForEach(viewModel.results) { species in
                            NavigationLink(destination: DetailView(pokemonName: species.pokemons.first?.name ?? species.name)) {
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(species.name.capitalized)
                                            .font(.headline)
                                        Text("Pokémons: \(species.pokemons.map { $0.name.capitalized }.joined(separator: ", "))")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    Spacer()
                                    Text("Rate: \(species.captureRate)")
                                        .font(.caption)
                                }
                            }

                            .listRowBackground(Color.fromPokeColor(species.colorName))
                        }
                    }
                    
                    if !viewModel.results.isEmpty && viewModel.hasMoreData {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                            .onAppear {
                                Task { await viewModel.loadNextPage() }
                            }
                    }
                    
                    // 到底了
                    if !viewModel.results.isEmpty && !viewModel.hasMoreData && !viewModel.isLoading {
                        Text("— 已经到底啦 —")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.vertical, 10)
                    }
                }
                
                // 搜索时的加载状态
                if viewModel.isLoading && viewModel.results.isEmpty {
                    Spacer()
                    ProgressView("Searching...")
                    Spacer()
                }
            }
            .navigationTitle("Pokémon Search")
        }
    }
}
