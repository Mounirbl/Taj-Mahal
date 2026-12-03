//
//  ListMenuView.swift
//  TajMahal
//
//  Created by Mounir on 19/11/2026.
//

import SwiftUI

struct ListMenuView: View {
    let dish: Dish
    
    var body: some View {
        HStack {
            Image(dish.imageName)
                .resizable()
                    .scaledToFill()
                    .frame(width: 84, height: 84)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading) {
                Text(dish.name)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(dish.description)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                
                Text(dish.price, format: .currency(code: "EUR"))
            }
            
        }
        .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    ListMenuView(
        dish: Dish(
            name: "Samosas aux légumes",
            description: "Délicieux chaussons frits garnis de légumes épicés",
            allergens: "Gluten",
            ingredients: "Pommes de terre, petits pois, épices",
            spiceLevel: .medium, 
            imageName: "Samosas",
            price: 5.50
        )
    )
}
