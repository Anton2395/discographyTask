//
//  StatisticsView.swift
//  discography
//
//  Created by Toha Shilin on 8.02.26.
//
import SwiftData
import SwiftUI
import Charts

struct StatisticsView: View {
    @Query var postList: [Post] = []
    
    @State private var animateChart = false
    
    private var hasViews: Bool {
        !postList.isEmpty && !postList.allSatisfy { $0.views == 0 }
    }
    
    var body: some View {
        ZStack {
            if !hasViews {
                Circle()
                    .fill(Color.gray)
                    .frame(width: 200, height: 200)
                    .overlay(
                        Text("No Views")
                            .foregroundColor(.white)
                            .font(.headline)
                    )
                    .opacity(animateChart ? 1 : 0)
                    .padding()
            } else {
                Chart(postList) { post in
                    SectorMark(
                        angle: .value("Views", post.views),
                        innerRadius: .ratio(0.5)
                    )
                    .foregroundStyle(by: .value("Song", post.title))
                }
                .frame(height: 300)
                .scaleEffect(animateChart ? 1 : 0.8)
                .rotationEffect(.degrees(animateChart ? 0 : -90))
                .opacity(animateChart ? 1 : 0)
                .padding()
            }
        }
            .onAppear {
                animateChart = false

                withAnimation(.easeOut(duration: 0.6)) {
                    animateChart = true
                }
            }
    }
    
}

#Preview {
    StatisticsView()
}
