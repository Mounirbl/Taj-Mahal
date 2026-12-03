// xcode: set sdk=iOS

//
//  MenuView.swift
//  TajMahal
//
//  Created by Amandine Cousin on 31/10/2023.
//

import SwiftUI

// Menu sous forme de liste
struct MenuView: View {
    let viewModel: ViewModel = ViewModel()
    
    var body: some View {
        NavigationStack{
            VStack {
                Text("MENU")
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Entrées")
                        
                        ForEach(viewModel.apetizerArray) { dish in
                            ListMenuView(dish: dish)
                        }
                        
                        Text("Plats principaux")
                        
                        ForEach(viewModel.mainCourseArray) { dish in
                            ListMenuView(dish: dish)
                        }
                    }
                    .padding()
                }
            }
            .background(Color(red: 241/255, green: 241/255, blue: 241/255)
                .ignoresSafeArea()
            )
        }
    }
}
#Preview {
    NavigationStack {
        MenuView()
    }
}
