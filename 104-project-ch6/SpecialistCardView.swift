//
//  SpecialistCardView.swift
//  104-project-ch6
//
//  Created by Tatiana6mo on 2/12/26.
//

import SwiftUI

struct SpecialistCardView: View {
    
    let specalist: Specialist
    
    var body: some View {
        HStack(spacing: 20) {
            
            Image(systemName: specalist.image)
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .foregroundStyle(Color("Primary"))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(specalist.name)
                    .font(.headline)
                    .foregroundStyle(Color("Primary"))
                
                Text(specalist.specialty)
                    .font(.subheadline)
                
                Text(specalist.salaryRange)
                    .font(.subheadline)
                    .bold()
             }
            
            Spacer()
            
            VStack {
                HStack{
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                    
                    Text(specalist.rating, format: .number.precision(.fractionLength(1)))
                        .font(.caption)
                }
                
                Button(action: {}) {
                    Text("Book")
                        .padding(.vertical, 6)
                        .padding(.horizontal, 12)
                        .background(Color("Primary"))
                        .foregroundStyle(.white)
                }
            }
        }
        .padding()
    }
}

#Preview {
    SpecialistCardView(
        specalist: Specialist(
            name: "Specialist Name",
            specialty: "Lashes",
            salaryRange: "$100 - $300",
            rating: 4.44,
            image: "person.fill"
        )
    )
}
