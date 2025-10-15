//
//  ExploreViewModel.swift
//  airbnb_clone
//
//  Created by Santiago Varela on 15/10/25.
//

import Foundation
import Combine

class ExploreViewModel: ObservableObject {
    @Published var listings = [Listing]()
    private let service: ExploreService
    
    init(service: ExploreService) {
        self.service = service
        
        Task {
            await fetchListings()
        }
    }
    
    func fetchListings() async {
        do {
            self.listings = try await service.fetchListings()
        } catch {
            print("DEBUG: Failed to fetch listings with errors: \(error.localizedDescription)")
        }
    }
}
