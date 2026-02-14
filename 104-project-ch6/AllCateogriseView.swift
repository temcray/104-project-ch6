//
//  AllCateogriseView.swift
//  104-project-ch6
//
//  Created by Tatiana6mo on 2/10/26.
//

import SwiftUI

struct AllCateogriseView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "progress.indicator")
                .font(.largeTitle).bold()
            
            Text("All Caregories")
                .font(.largeTitle).bold()
            
            Text("Under construction...")
                .foregroundStyle(Color.gray)
            
        }
        .navigationTitle("All Categories")
        .navigationBarTitleDisplayMode(.inline)
        .padding()
    }
}

#Preview {
    AllCateogriseView()
}
