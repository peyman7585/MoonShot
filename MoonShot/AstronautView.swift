//
//  AstronautView.swift
//  MoonShot
//
//  Created by Peyman on 9/20/25.
//

import SwiftUI

struct AstronautView: View {
    let astronauts: Astronaut
    var body: some View {
        ScrollView{
            VStack{
                Image(astronauts.id)
                    .resizable()
                    .scaledToFit()
                Text(astronauts.description)
                    .padding()
                
            }
           
        }
        .background(.darkBackground)
        .navigationTitle(astronauts.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json")
    return AstronautView(astronauts: astronauts["aldrin"]!)
        .preferredColorScheme(.dark)
}
