//
//  HomeView.swift
//  Fitness Buddy
//
//  Created by Mohd Haris on 14/03/26.
//

import SwiftUI

struct HomeView: View {
    
    
    @StateObject var viewmodel = homeVM()
    
    var body: some View {
        NavigationStack {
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
                                
                                Text("\(viewmodel.clories) kcal")
                                    .bold()
                            }
                            .padding(.bottom)
                            
                            VStack(alignment: .leading,spacing: 8) {
                                Text("Active")
                                    .font(.callout)
                                    .bold()
                                    .foregroundStyle(.green)
                                
                                Text("\(viewmodel.active) mins")
                                    .bold()
                            }
                            .padding(.bottom)
                            
                            VStack(alignment: .leading,spacing: 8) {
                                Text("Stand")
                                    .font(.callout)
                                    .bold()
                                    .foregroundStyle(.blue)
                                
                                Text("\(viewmodel.stand) hours")
                                    .bold()
                            }
                            .padding(.bottom)
                        }
                        Spacer()
                        
                        ZStack{
                            ProgressCircleView(progress: $viewmodel.clories, goal: 60, progressColor: .red)
                            ProgressCircleView(progress: $viewmodel.active, goal: 60, progressColor: .green)
                                .padding(.all,20)
                            ProgressCircleView(progress: $viewmodel.stand, goal: 7, progressColor: .blue)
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
                        ForEach(viewmodel.mockData,id: \.id) { data in
                            ActivityCard(activity: data)
                        }
                        
                    }
                    .padding(.horizontal)
                    
                    
                    
                    HStack{
                        Text("Recent Workouts")
                            .font(.title2)
                        Spacer()
                        NavigationLink {
                            EmptyView()
                        } label: {
                            Text("See More")
                                .padding(.all,10)
                                .foregroundStyle(.white)
                                .background(.blue)
                                .cornerRadius(404)
                            
                            
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    
                    LazyVStack{
                        ForEach(viewmodel.workoutMockData, id: \.id) { data in
                            workoutCard(workout: data)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
