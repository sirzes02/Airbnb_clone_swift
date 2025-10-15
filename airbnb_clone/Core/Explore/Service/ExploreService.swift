//
//  ExploreService.swift
//  airbnb_clone
//
//  Created by Santiago Varela on 15/10/25.
//

import Foundation

class ExploreService {
    func fetchListings() async throws -> [Listing]{
        return DeveloperPreview.shared.listings
    }
}
