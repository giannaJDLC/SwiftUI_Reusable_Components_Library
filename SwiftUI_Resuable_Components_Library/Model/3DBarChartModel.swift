//
//  3DBarChartModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import Foundation
import SwiftUI

//Individual Bar
struct BarChartDataPoint: Identifiable, Hashable {
    let id = UUID()
    let label: String
    let value: Double
    let color: Color
}

//Data Set
struct BarChartDataSet: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let dataPoints: [BarChartDataPoint]
}
