//
//  PieChartComponent.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import SwiftUI

import SwiftUI

struct PieChartComponent: View {
    let segments: [PieChartSegment] 

    var body: some View {
        GeometryReader { geometry in
            let radius = min(geometry.size.width, geometry.size.height) / 2
            let center = CGPoint(x: geometry.size.width / 2, y: geometry.size.height / 2)
            
            let total = segments.reduce(0) { $0 + $1.value }
            
            guard total > 0 else {
                return AnyView(
                    Circle()
                        .stroke(Color.gray, lineWidth: 1)
                        .overlay(Text("No Data").font(.caption).foregroundColor(.gray))
                )
            }
            

            var cumulativeAngle: Angle = .degrees(0)
            let segmentsWithAngles: [(segment: PieChartSegment, startAngle: Angle, endAngle: Angle)] = segments.map { segment in
                let segmentAngle = Angle.degrees(segment.value / total * 360)
                let start = cumulativeAngle
                let end = cumulativeAngle + segmentAngle
                cumulativeAngle = end
                return (segment, start, end)
            }
            
          
            return AnyView(
                ZStack {
                    ForEach(segmentsWithAngles, id: \.segment.id) { item in
                        Path { path in
                            path.move(to: center)
                            path.addArc(center: center,
                                        radius: radius,
                                        startAngle: item.startAngle,
                                        endAngle: item.endAngle,
                                        clockwise: false)
                            path.closeSubpath()
                        }
                        .fill(item.segment.color)
                    }
                }
            )
        }
    }
}
