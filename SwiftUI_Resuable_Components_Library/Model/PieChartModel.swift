//
//  PieChartModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import Foundation
import SwiftUICore

//Individual PieChart Segment
struct PieChartSegment: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let value: Double
    let color: Color
}

//PieChart Data set
struct PieChartDataSet: Identifiable, Hashable { 
    let id = UUID()
    let name: String
    let segments: [PieChartSegment]
}
