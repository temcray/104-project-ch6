//
//  StepsView.swift
//  104-project-ch6
//
//  Created by Tatiana6mo on 2/5/26.
//

import SwiftUI

struct StepsView: View {
    var body: some View {
        
        VStack(spacing: 60) {
            
            //TITLE
            VStack{
                Text("Goal Achieved!")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color("Accent"))
                    .brightness(-0.2)
                
                Text("Share with friends")
                    .font(.title2)
                
            }// end of vstack
            
            
            //CARD
            VStack(spacing:16){
                
                //USER NAME
                HStack{
                    Image("people")
                        .resizable()
                        .scaledToFit()  // CALL TO FIT
                        .frame(width: 30, height: 30)
                        .clipShape(Circle())
                    
                    Text("Tatiana McCray")
                    //.font(.system(size: 20))
                        .font(.headline)
                    
                    Spacer()
                    
                    
                    Image(systemName: "waveform.path.ecg")
                        .font(.headline)
                        .foregroundStyle(Color("Accent"))
                    
                    }// end of hstack
                
                .padding()
                
                //RING
                ZStack {
                    Circle()
                        .stroke(lineWidth: 12)
                        .foregroundStyle(Color("Accent"))
                    
                    VStack {
                        Image(systemName: "figure.walk")
                            .font(Font.largeTitle)
                        
                    Text("8000")
                            .font(.title.bold())
                        
                        Text("Steps Today")
                            .font(.subheadline)
                    }// end of vstack
                    
                }// end of zstack
                .frame(width: 160, height: 160)
                .padding()
                
                // CAL AND GOAL
                HStack {
                    VStack{
                        Text("1,000 Cal")
                            .font(.subheadline)
                            .bold()
                            .padding(.horizontal, 32)
                        Text("Cal Bruning")
                            .foregroundStyle(.gray)
                    }// end of vstack 1
                    Spacer()
                        
                        VStack{
                            Text(" 8,000")
                                .font(.subheadline)
                                .bold()
                                .padding(.horizontal, 32)
                            Text("Daily Goal")
                                .font(.footnote)
                                .foregroundStyle(.gray)
                        }// end of vstack 2
                    
                }// end of hstack
            }// end of vstack
            .background(.white)
            .cornerRadius(12)
            .shadow(color: .gray.opacity(0.4),radius: 6)
            .padding(.horizontal, 32)
            
            
            //ACTIONS
            VStack(spacing:16){
                Text("Share your acthiment with the #walkforlife")
                Button("Share with friends") {
                    
                }
                .buttonStyle(.borderedProminent)
                .tint(Color("Accent"))
                
            }// end of vstack
            
            
            
           
            
        }//end of vstack
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("Background"))
        
    }//END OF BOBY
}// END OF VIEW

#Preview {
    StepsView()
}
