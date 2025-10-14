//
//  ListingImageCarouselView.swift
//  airbnb_clone
//
//  Created by Santiago Varela on 14/10/25.
//

import SwiftUI

struct ListingImageCarouselView: View {
    let images = [
        "listing-1",
        "listing-2",
        "listing-3"
    ]
    
    var body: some View {
        TabView {
            ForEach(images, id: \.self) { image in
                Image(image)
                    .resizable()
            }
        }
        .tabViewStyle(.page)
    }
}

#Preview {
    ListingImageCarouselView()
}
