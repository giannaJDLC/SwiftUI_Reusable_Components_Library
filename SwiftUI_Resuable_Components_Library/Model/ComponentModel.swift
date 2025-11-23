//
//  ComponentModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/22/25.
//

import Foundation
import SwiftUI

enum ComponentType: String, CaseIterable, Identifiable {
    case multiSelector = "Multi-Selector Component"
    case pieChart = "Pie Chart Component"
    case threeDBarChart = "3D Bar Chart Component"
    case swipeableCard = "Swipeable Card Component"
    case customPopup = "Custom Pop-up System"
    
    var id: String { self.rawValue }
    
    var displayName: String {
        return self.rawValue
    }
}


