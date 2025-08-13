//
//  FeaturedDeviceView.swift
//  Touchdown
//
//  Created by Erick Nungaray on 12/08/25.
//

import SwiftUI

struct FeaturedTabView: View {
    var body: some View {
            TabView {
                ForEach(players) { player in
                    FeaturedItemView(player: player)
                        .padding(.horizontal, 16)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .frame(height: 260) // 👈 clave: da altura al carrusel
        }
}

#Preview {
    FeaturedTabView()
}
