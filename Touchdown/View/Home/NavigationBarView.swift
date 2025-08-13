//
//  NavigationBarView.swift
//  Touchdown
//
//  Created by Erick Nungaray on 12/08/25.
//

import SwiftUI

struct NavigationBarView: View {
    //Properties
    @State private var isAnimated: Bool = false
    //body
    var body: some View {
        HStack {
            Button(action: {}, label: {
                Image(systemName: "magnifyingglass")
                    .font(.title)
                    .foregroundColor(.black)
                
            })
            Spacer()
            LogoView()
                .opacity(isAnimated ? 1 : 0)
                .offset(x: 0,y: isAnimated ? 0 : -25)
                .onAppear(perform:{withAnimation(.easeOut(duration: 0.5)){
                    isAnimated.toggle()
                }
                })
            Spacer()
            Button(action: {},label:{
                Image(systemName: "cart")
                    .font(.title)
                    .foregroundColor(.black)
                
                Circle()
                    .fill(Color.red)
                    .frame(width: 14, height: 14, alignment: .center)
                    .offset(x: 13, y: -10)
            })
        }
    }
}

#Preview {
    NavigationBarView()
}
