//
//  WelcomeView.swift
//  TajMahal
//
//  Created by Amandine Cousin on 31/10/2023.
//

import SwiftUI

// Page d'accueil
struct WelcomeView: View {
    var body: some View {
        NavigationStack{
            VStack {
                
                Image("TajMahal")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 335 , height:423)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .padding()
                
                VStack (alignment: .leading,spacing: 12){
                    Text("Restaurant indien")
                        .font(.callout)
                        .foregroundStyle(.gray)
                    
                    HStack{
                        Text("Taj Mahal")
                            .font(.title3)
                        Spacer()
                        Image("Logo")
                            .resizable()
                            .frame(width: 50 , height: 50)
                            .scaledToFit()
                            .colorMultiply(.gray)
                        
                    }
                    LineView(imageName: "clock", leftText: "Mardi", rightText: "11h30 - 14h30・ 18h30 - 22h00")
                        .foregroundColor(Color.customGray)
                    
                    LineView(imageName: "frying.pan", leftText: "Type de service", rightText: "À emporter")
                        .foregroundColor(Color.customGray)
                    
                    
                    LineView(imageName: "location", leftText: "12  Avenue de la Brique - 75010 Paris", rightText: "")
                        .foregroundColor(Color.customGray)
                    
                    LineView(imageName: "globe", leftText: "www.tajmahal.fr", rightText: "")
                        .foregroundColor(Color.customGray)
                    
                    LineView(imageName: "phone", leftText: "06 12 34 56 78", rightText: "")
                        .foregroundColor(Color.customGray)
                    
                }
                .padding()
                
                
                NavigationLink {
                    MenuView()
                        .navigationBarTitleDisplayMode(.inline) // Centre le titre
                    
                } label : {
                    Text("Accéder au menu")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(15)
                        .background(Color.customRed)
                        .cornerRadius(10)
                    
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

#Preview {
    WelcomeView()
}
