//
//  CategoryView.swift
//  104-project-ch6
//
//  Created by Tatiana6mo on 2/10/26.
//

import SwiftUI

struct CategoryView: View {
    let icon: String
    let title: String
    var body: some View {
        
        VStack {
            
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .background(Color(.red))
                .clipShape(.circle)
                .foregroundStyle(Color("Secondary"))
            
            Text("Text")
                .font(.headline)
             
        }
        .frame(width: 100)
    }
}

#Preview {
    CategoryView(icon: "eye", title: "Lashes")
}
