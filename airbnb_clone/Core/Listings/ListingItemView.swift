//
//  ListingItemView.swift
//  airbnb_clone
//
//  Created by Santiago Varela on 14/10/25.
//

import SwiftUI

struct ListingItemView: View {
    let images = [
        "listing-1",
        "listing-2",
        "listing-3"
    ]
    
    var body: some View {
        VStack(spacing: 8) {
            // Images
            TabView {
                ForEach(images, id: \.self) { image in
                    Image(image)
                        .resizable()
                }
            }
            .frame(height: 320)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .tabViewStyle(.page)
            
            // Listing details
            HStack(alignment: .top) {
                // Details
                VStack(alignment: .leading) {
                    Text("Miami, Florida")
                        .fontWeight(.semibold)
                    Text("12 mi away")
                        .foregroundStyle(.gray)
                    Text("Nov 3 - 10")
                        .foregroundStyle(.gray)

                    HStack(spacing: 4) {
                        Text("$567")
                            .fontWeight(.semibold)
                        Text("night")
                    }
                }
                
                Spacer()
                
                // Rating
                HStack(spacing: 2) {
                    Image(systemName: "star.fill")
                    Text("4.86")
                }
            }
            .font(.footnote)
        }
    }
}

#Preview {
    ListingItemView()
}
