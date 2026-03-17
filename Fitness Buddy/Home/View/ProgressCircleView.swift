//
//  ProgressCircleView.swift
//  Fitness Buddy
//
//  Created by Mohd Haris on 14/03/26.
//

import SwiftUI

struct ProgressCircleView: View {
    @Binding var progress: Int
    var goal: Int
    var progressColor: Color
    private let lineWidth: CGFloat = 20
    var body: some View {
        ZStack {
            Circle()
                .stroke(progressColor.opacity(0.3),lineWidth: lineWidth)
            
            Circle()
                .trim(from: 0,to: (CGFloat(progress)/CGFloat(goal)))
                .stroke(progressColor,style: StrokeStyle(lineWidth: lineWidth,lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(radius: 5)
        }
    }
}

#Preview {
    ProgressCircleView(progress: .constant(9), goal: 10, progressColor: .blue)
}
