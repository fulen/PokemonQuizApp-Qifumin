//
//  SearchViewModel.swift
//  PokemonQuizApp
//
//  Created by qifumin on 2026/6/25.
//

import Foundation
import Combine

class SearchViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var results: [SpeciesSearchResult] = []
    @Published var isLoading: Bool = false
    @Published var hasMoreData: Bool = true
    
    private var cancellables = Set<AnyCancellable>()
    private var currentPageOffset = 0
    private let pageSize = 20
    
    init() {
        // Debounce 防抖搜索
        $searchText
            .debounce(for: .milliseconds(600), scheduler: RunLoop.main)
            // 清空输入框触发请求
            .sink { [weak self] text in
                guard let self = self else { return }
                
                Task { @MainActor in
                    await self.searchSpecies(name: text, isNewSearch: true)
                }
            }
            .store(in: &cancellables)
    }
    
    /// 搜索
    @MainActor
    func searchSpecies(name: String, isNewSearch: Bool) async {
        if isNewSearch {
            currentPageOffset = 0
            isLoading = true
            hasMoreData = true
        }
        
        do {
            let newResults = try await PokemonService.shared.searchSpecies(
                name: name,
                limit: pageSize,
                offset: currentPageOffset
            )
            
            if isNewSearch {
                results = newResults
            } else {
                results.append(contentsOf: newResults)
            }
            
            currentPageOffset += pageSize
            if newResults.count < pageSize {
                hasMoreData = false
            }
        } catch {
            print("Search Error: \(error)")
        }
        
        if isNewSearch {
            isLoading = false
        }
    }
    
    func loadNextPage() async {
        guard !isLoading, hasMoreData else { return }
        isLoading = true
        await searchSpecies(name: searchText, isNewSearch: false)
        isLoading = false
    }
}
