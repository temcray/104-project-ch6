//
//  SpeaclistView.swift
//  104-project-ch6
//
//  Created by Tatiana6mo on 2/10/26.
//

import SwiftUI

struct SpeaclistView: View {
    
    let speacialistLis: [Specialist] = [
        Specialist(name: "Name 1", specialty: "Specialty 1", salaryRange: "$00 - $00", rating: 00.00, image: "person.fill"),
        Specialist(name: "Name 2", specialty: "Specialty 1", salaryRange: "$00 - $00", rating: 00.00, image: "person.fill"),
        Specialist(name: "Name 3", specialty: "Specialty 1", salaryRange: "$00 - $00", rating: 00.00, image: "person.fill"),
        Specialist(name: "Name 4", specialty: "Specialty 1", salaryRange: "$00 - $00", rating: 00.00, image: "person.fill"),
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color("Primary")
                    .ignoresSafeArea()
                
                VStack(spacing: 40){
                    
                    
                    VStack(spacing: 20){
                        Text("Find your \nTop Specialist")
                            .font(.largeTitle.bold())
                            .multilineTextAlignment(.center)
                            .foregroundStyle(Color("Secondary"))
                        
                        TextField("Seach for beaty speacialist....", text: .constant(""))
                            .padding()
                            .background(Color("Secondary")
                            .cornerRadius(20))
                            
                    }// end VSTACK2
                    .padding(.horizontal,40)
                    
                    
                    // Categories
                    VStack(spacing: 20){
                        
                        HStack{
                            Text("Categorist")
                                .font(.title2).bold()
                            
                            Spacer()
                            
                            //NavigationLink
                            NavigationLink(destination: AllCateogriseView()) {
                                Text("See All")
                                    .font(.headline)
                                    .foregroundStyle(Color("Primary"))
                            }
                            
                        }// END HSTACK
                        .padding()
                        
                        ScrollView(.horizontal, showsIndicators: false){
                            
                            HStack(spacing: 40){
                                CategoryView(icon: "hand.raised", title: "Nails")
                                CategoryView(icon: "eye", title: "Lashes")
                                CategoryView(icon: "wind", title: "Hair")
                                CategoryView(icon: "hands.and.sparkles", title: "Massage")
                                CategoryView(icon: "face.smiling", title: "Facial")
                                    
                                    
                                ScrollView(.horizontal, showsIndicators: false){ } }// END SCROLL
                            
                          }
                        
                        // Top specailist
                        VStack(alignment:.leading) {
                            
                            Text("Top Specialist")
                                .font(.title2).bold()
                                
                            
                            ScrollView(.vertical, showsIndicators: false){
                                VStack(spacing: 20){
                                    ForEach(speacialistLis) {specialist in SpecialistCardView(specalist: specialist)
                                        
                                    }
                                }
                            }
                        }
                        
                    }// END VSTACK3
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color("Secondary"))
                    
                }// end Vstack1
                
            }// end ZSTACK
            
        }// end nav
        
    }// end body
}// end view

#Preview {
    SpeaclistView()
}

