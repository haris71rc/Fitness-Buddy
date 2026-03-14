//
//  HomeView.swift
//  Fitness Buddy
//
//  Created by Mohd Haris on 14/03/26.
//

import SwiftUI

struct HomeView: View {
    @State var clories: Int = 50
    @State var active: Int = 44
    @State var stand: Int = 4
    
    var mockData = [
        Activity(id: 0, title: "Today Steps", subtitle: "Goal 10,000", image: "figure.walk", tintColor: .green, amount: "6,121"),
        Activity(id: 1, title: "Today Steps", subtitle: "Goal 12,000", image: "figure.walk", tintColor: .red, amount: "2,121")
    ]
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment:.leading){
                Text("Welcome")
                    .font(.largeTitle)
                    .padding()
                
                HStack{
                    Spacer()
                    VStack{
                        VStack(alignment: .leading,spacing: 8) {
                            Text("Calories")
                                .font(.callout)
                                .bold()
                                .foregroundStyle(.red)
                            
                            Text("123 kcal")
                                .bold()
                        }
                        .padding(.bottom)
                        
                        VStack(alignment: .leading,spacing: 8) {
                            Text("Active")
                                .font(.callout)
                                .bold()
                                .foregroundStyle(.green)
                            
                            Text("52 mins")
                                .bold()
                        }
                        .padding(.bottom)
                        
                        VStack(alignment: .leading,spacing: 8) {
                            Text("Stand")
                                .font(.callout)
                                .bold()
                                .foregroundStyle(.blue)
                            
                            Text("8 hours")
                                .bold()
                        }
                        .padding(.bottom)
                    }
                    Spacer()
                    
                    ZStack{
                        ProgressCircleView(progress: $clories, goal: 60, progressColor: .red)
                        ProgressCircleView(progress: $active, goal: 60, progressColor: .green)
                            .padding(.all,20)
                        ProgressCircleView(progress: $stand, goal: 7, progressColor: .blue)
                            .padding(.all,40)
                    }
                    .padding(.horizontal)
                    Spacer()
                }
                .padding()
                
                HStack{
                    Text("Fitness Activity")
                        .font(.title2)
                    Spacer()
                    Button {
                        print("see more")
                    } label: {
                        Text("See More")
                            .foregroundStyle(.white)
                            .background(
                                RoundedRectangle(cornerRadius: 5111, style: .circular)
                                    .foregroundColor(Color(.blue))
                            )
                        
                    }
                    .buttonStyle(.glassProminent)

                }
                .padding(.horizontal)
                
                LazyVGrid(columns: Array(repeating: GridItem(spacing:8), count: 2)) {
                    ForEach(mockData,id: \.id) { data in
                        ActivityCard(activity: data)
                    }
                  
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    HomeView()
}
