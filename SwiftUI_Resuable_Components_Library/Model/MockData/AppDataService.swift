//
//  AppDataService.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import SwiftUI

class AppDataService {
    //MULTI-SELECTOR DATA SET 
    static let multiSelectorDataSets: [MultiSelectorDataSet] = [
        MultiSelectorDataSet(name: "Fruits", items: [
            SelectableItem(name: "Apple"), SelectableItem(name: "Banana"), SelectableItem(name: "Orange"), SelectableItem(name: "Grape"), SelectableItem(name: "Strawberry")
        ]),
        MultiSelectorDataSet(name: "Vegetables", items: [
            SelectableItem(name: "Carrot"), SelectableItem(name: "Broccoli"), SelectableItem(name: "Spinach"), SelectableItem(name: "Potato"), SelectableItem(name: "Cucumber")
        ]),
        MultiSelectorDataSet(name: "Colors", items: [
            SelectableItem(name: "Red"), SelectableItem(name: "Green"), SelectableItem(name: "Blue"), SelectableItem(name: "Yellow"), SelectableItem(name: "Purple"), SelectableItem(name: "Black"), SelectableItem(name: "White")
        ])
    ]
    
    //PIE CHART DATA SET
    static let pieChartDataSets: [PieChartDataSet] = [
            PieChartDataSet(name: "Department Budget", segments: [
                PieChartSegment(name: "R&D", value: 300, color: .purple),
                PieChartSegment(name: "Marketing", value: 200, color: .orange),
                PieChartSegment(name: "Sales", value: 250, color: .red),
                PieChartSegment(name: "HR", value: 100, color: .blue)
            ]),
            PieChartDataSet(name: "Quarterly Expenses", segments: [
                PieChartSegment(name: "Q1", value: 120, color: .green),
                PieChartSegment(name: "Q2", value: 180, color: .yellow),
                PieChartSegment(name: "Q3", value: 90, color: .brown),
                PieChartSegment(name: "Q4", value: 210, color: .cyan)
            ])
        ]


}
