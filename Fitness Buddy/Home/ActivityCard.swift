//
//  ActivityCard.swift
//  Fitness Buddy
//
//  Created by Mohd Haris on 14/03/26.
//

import SwiftUI

struct Activity{
    let id: Int
    let title: String
    let subtitle: String
    let image: String
    let tintColor: Color
    let amount: String
    
}
struct ActivityCard: View {
    @State var activity: Activity
    var body: some View {
        ZStack{
            Color(uiColor: .systemGray6)
                .cornerRadius(15)
            
            VStack(){
                HStack(alignment:.top){
                    VStack(alignment:.leading,spacing:8) {
                        Text(activity.title)
                            .font(.headline)
                        
                        Text(activity.subtitle)
                            .font(.caption)
                    }
                    Spacer()
                    Image(systemName: activity.image)
                        .resizable()
                        .frame(width: 20,height: 20)
                        .foregroundStyle(activity.tintColor)
                }
                
                Text(activity.amount)
                    .font(.title)
                    .bold()
                    .padding()
               
            }
            .padding()
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    ActivityCard(activity: Activity(id: 0, title: "Today Steps", subtitle: "Goal 10,000", image: "figure.walk", tintColor: .green, amount: "6,121"))
}
