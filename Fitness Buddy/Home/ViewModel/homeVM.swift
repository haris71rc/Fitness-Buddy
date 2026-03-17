//
//  homeVM.swift
//  Fitness Buddy
//
//  Created by Mohd Haris on 18/03/26.
//

import SwiftUI
import Combine


class homeVM: ObservableObject{
    
    @State var clories: Int = 50
    @State var active: Int = 44
    @State var stand: Int = 4
    
    @Published var mockData = [
        Activity(id: 0, title: "Today Steps", subtitle: "Goal 10,000", image: "figure.walk", tintColor: .green, amount: "6,121"),
        Activity(id: 1, title: "Today Steps", subtitle: "Goal 12,000", image: "figure.walk", tintColor: .red, amount: "2,121")
    ]
    
    @Published var workoutMockData = [
        Workout(id: 0, image: "figure.run", title: "Running", tintColor: Color.green, duration: "23 Mins", date: "Aug 3", calories: "23 kCal"),
        Workout(id: 1, image: "figure.run", title: "Running", tintColor: Color.green, duration: "23 Mins", date: "Aug 5", calories: "23 kCal"),
        Workout(id: 2, image: "figure.run", title: "Running", tintColor: Color.green, duration: "23 Mins", date: "Aug 7", calories: "23 kCal"),
        Workout(id: 3, image: "figure.run", title: "Running", tintColor: Color.green, duration: "23 Mins", date: "Aug 9", calories: "23 kCal"),
        Workout(id: 4, image: "figure.run", title: "Running", tintColor: Color.green, duration: "23 Mins", date: "Aug 30", calories: "23 kCal")
    ]
    
}
