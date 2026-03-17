//
//  workoutCard.swift
//  Fitness Buddy
//
//  Created by Mohd Haris on 18/03/26.
//

import SwiftUI

struct Workout{
    let id: Int
    let image: String
    let title: String
    let tintColor: Color
    let duration: String
    let date: String
    let calories: String
}

struct workoutCard: View {
    
    @State var workout: Workout
    var body: some View {
        HStack{
            Image(systemName: workout.image)
                .resizable()
                .frame(width: 48,height: 48)
                .foregroundStyle(workout.tintColor)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
            
            VStack(spacing: 18){
                HStack{
                    Text(workout.title)
                        .font(.title3)
                        .bold()
                    
                    Spacer()
                    
                    Text(workout.duration)
                }
                
                HStack{
                    Text(workout.date)
                    
                    Spacer()
                    
                    Text(workout.calories)
                }
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    workoutCard(workout: Workout(id: 0, image: "figure.run", title: "Running", tintColor: Color.green, duration: "23 Mins", date: "Aug 3", calories: "23 kCal"))
}
