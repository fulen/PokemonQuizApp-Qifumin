//
//  ContentView.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/25.
//

import SwiftUI

struct DetailView: View {
    @StateObject private var viewModel: DetailViewModel
    
    init(pokemonName: String) {
        _viewModel = StateObject(wrappedValue: DetailViewModel(pokemonName: pokemonName))
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    // 加载状态
                    ProgressView("Loading details...")
                } else if let error = viewModel.errorMessage {
                    // 错误状态
                    VStack(spacing: 20) {
                        Text("⚠️")
                            .font(.largeTitle)
                        Text(error)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        Button("Retry") {
                            viewModel.loadDetail()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } else if let detail = viewModel.detail {
                    // 成功加载数据
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            Text(detail.name.capitalized)
                                .font(.largeTitle)
                                .bold()
                            
                            Divider()
                            
                            if !detail.abilities.isEmpty {
                                Text("Abilities")
                                    .font(.title2)
                                    .bold()
                                ForEach(detail.abilities, id: \.self) { ability in
                                    Text("• " + ability.capitalized)
                                }
                            } else {
                                Text("No abilities found.")
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Details")
            .onAppear {
                viewModel.loadDetail()
            }
        }
    }
}
