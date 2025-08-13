//
//  ContentView.swift
//  Touchdown
//
//  Created by Erick Nungaray on 12/08/25.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack{
            VStack(spacing: 0) {
                NavigationBarView()
                    .padding(.horizontal, 15)
                    .padding(.bottom)
                    .padding(.top,
                             UIApplication.shared.windows.first?.safeAreaInsets.top)
                    .background(Color.white)
                    .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 5)
                
                ScrollView(.vertical, showsIndicators: false, content: {
                    VStack{
                        FeaturedTabView()
                            .padding(.vertical,20)
                        FooterView()
                            .padding(.horizontal)
                    }//vstack
                })//scroll
                
            }//vstack
            .background(colorBackground.ignoresSafeArea(.all, edges: .all))
        }
        .ignoresSafeArea(.all, edges: .top)
    }
}

#Preview {
    ContentView()
}
