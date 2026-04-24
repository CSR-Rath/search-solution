//
//  ContentView.swift
//  search-solution
//
//  Created by Sophearath.chhan on 4/24/26.
//

import SwiftUI
import Combine

struct ContentView: View {
    
    @StateObject var vm = SearchViewModel()
     
     var body: some View {

         TextField("Search...", text: $vm.searchText)
             .textFieldStyle(RoundedBorderTextFieldStyle())
             .padding()
     }
}

#Preview {
    ContentView()
}

final class SearchViewModel: ObservableObject {
    
    @Published var searchText: String = ""
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        $searchText
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] text in
                self?.fetchAPI(query: text)
            }
            .store(in: &cancellables)
    }
    
    
    func fetchAPI(query: String) {
        print("🔥 API CALL:", query)
    }
}
