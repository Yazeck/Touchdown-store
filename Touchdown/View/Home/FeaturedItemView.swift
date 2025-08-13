//
//  FeaturedItemView.swift
//  Touchdown
//
//  Created by Erick Nungaray on 12/08/25.
//

import SwiftUI

struct FeaturedItemView: View {
    let player: Player
    var body: some View {
            Image(player.image)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .shadow(radius: 4)
        }
}

#Preview {
    FeaturedItemView(player: players[0])
}
