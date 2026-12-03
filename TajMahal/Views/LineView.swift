//
//  LineView.swift
//  TajMahal
//
//  Created by Mounir on 04/11/2026.
//

import SwiftUI

struct LineView: View {
    
    let imageName: String
    let leftText: String
    let rightText: String
    
    var body: some View {
        HStack {
            
            // On utilise la variable imageName ici
            Image(systemName:imageName)
            
            // On utilise la variable leftText ici
            Text(leftText)
            
            Spacer()
            
            // On utilise la variable rightText ici
            Text(rightText)
        }
    }
}

#Preview {
    // On passe de vraies valeurs d'exemple pour la preview
    LineView(imageName: "clock", leftText: "Mardi", rightText: "11h30 - 14h30・ 18h30 - 22h00")
}
