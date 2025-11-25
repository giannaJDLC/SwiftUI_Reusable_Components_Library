//
//  3DBarChartComponent.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//
import SwiftUI

struct ThreeDBarChartComponent: View {
    let dataPoints: [BarChartDataPoint]

    let labelHeight: CGFloat = 20
    let minBarWidth: CGFloat = 20
    let spaceBetweenBars: CGFloat = 8
    let barVerticalPadding: CGFloat = 10

    var body: some View {
        GeometryReader { geometry in
            guard !dataPoints.isEmpty else {
                return AnyView(
                    Text("No Data Available")
                        .foregroundColor(.gray)
                        .font(.headline)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                )
            }

            let maxValue = dataPoints.map { $0.value }.max() ?? 1.0
            let availableBarDrawingHeight = geometry.size.height - labelHeight - (barVerticalPadding * 2)
            let heightScaleFactor = availableBarDrawingHeight / maxValue

            let numberOfBars = CGFloat(dataPoints.count)
            
            let totalGapWidth = (numberOfBars + 1) * spaceBetweenBars

            let totalBarWidths = geometry.size.width - totalGapWidth
            
            let barWidth = max(minBarWidth, totalBarWidths / numberOfBars)

            return AnyView(
                HStack(alignment: .bottom, spacing: spaceBetweenBars) {
                    ForEach(dataPoints) { dataPoint in
                        VStack(spacing: 0) {
                            // Bar
                            Rectangle()
                                .fill(dataPoint.color)
                                .frame(width: barWidth,
                                       height: dataPoint.value * heightScaleFactor)
                                .cornerRadius(5)
                                .shadow(radius: 2, x: 2, y: 2)
                                .transition(.opacity)
                            
                            // Label
                            Text(dataPoint.label)
                                .font(.caption)
                                .lineLimit(1)
                                .minimumScaleFactor(0.6)
                                .frame(height: labelHeight)
                                .fixedSize(horizontal: true, vertical: false)
                                .padding(.top, 5)
                                .frame(width: barWidth)
                        }
                    }
                }
                .padding(.horizontal, spaceBetweenBars)
                .padding(.vertical, barVerticalPadding)
                .animation(.easeInOut(duration: 0.3), value: dataPoints)
                .frame(minHeight: geometry.size.height)
            )
        }
        .frame(maxHeight: .infinity)
    }
}
