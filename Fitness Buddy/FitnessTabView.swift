//
//  TabView.swift
//  Fitness Buddy
//
//  Created by Mohd Haris on 14/03/26.
//

import SwiftUI

struct FitnessTabView: View {
    
    init(){
        let appearance = UITabBarAppearance()
        
        appearance.configureWithOpaqueBackground()
        appearance.stackedLayoutAppearance.selected.iconColor = .green
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor : UIColor.green]
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    @State var selectedTab = "Home"
    var body: some View {
        TabView{
            Tab("Home",systemImage: "house"){
                HomeView()
                    .tag("Home")
            }
            
            Tab("Historic", systemImage: "chart.line.uptrend.xyaxis") {
                HistoricDataView()
                    .tag("Historic")
            }
        }
        //.tint(.green)
    }
}

#Preview {
    FitnessTabView()
}
