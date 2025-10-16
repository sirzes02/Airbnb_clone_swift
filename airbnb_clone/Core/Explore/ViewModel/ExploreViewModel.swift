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
    @Published var searchLocation = ""
    private let service: ExploreService
    private var listingCopy = [Listing]()
    
    init(service: ExploreService) {
        self.service = service
        
        Task {
            await fetchListings()
        }
    }
    
    func fetchListings() async {
        do {
            self.listings = try await service.fetchListings()
            self.listingCopy = listings
        } catch {
            print("DEBUG: Failed to fetch listings with errors: \(error.localizedDescription)")
        }
    }
    
    func updateListingForLocation() {
        let filteredListing = listings.filter {
            $0.city.lowercased() == searchLocation.lowercased() ||
            $0.state.lowercased() == searchLocation.lowercased()
        }
        
        self.listings = filteredListing.isEmpty ? listingCopy : listings
    }
}
