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
    
    //3D BAR CHART DATA SET
    static let barChartDataSets: [BarChartDataSet] = [
            BarChartDataSet(name: "Monthly Revenue", dataPoints: [
                BarChartDataPoint(label: "Jan", value: 85, color: .blue),
                BarChartDataPoint(label: "Feb", value: 120, color: .cyan),
                BarChartDataPoint(label: "Mar", value: 95, color: .green),
                BarChartDataPoint(label: "Apr", value: 150, color: .orange),
                BarChartDataPoint(label: "May", value: 110, color: .red),
                BarChartDataPoint(label: "Jun", value: 130, color: .purple)
            ]),
            BarChartDataSet(name: "Website Traffic", dataPoints: [
                BarChartDataPoint(label: "Week 1", value: 250, color: .indigo),
                BarChartDataPoint(label: "Week 2", value: 310, color: .pink),
                BarChartDataPoint(label: "Week 3", value: 280, color: .teal),
                BarChartDataPoint(label: "Week 4", value: 350, color: .mint)
            ])
        ]
    
    //SWIPEABLE CARD DATA SET
    static let swipeCardDataSets: [SwipeableCardDataSet] = [
            SwipeableCardDataSet(name: "Destinations", cards: [
                SwipeableCard(title: "Mountain Hike", description: "Explore breathtaking trails.", imageName: "mountain.2.fill"),
                SwipeableCard(title: "Beach Retreat", description: "Relax by the ocean waves.", imageName: "beach.umbrella.fill"),
                SwipeableCard(title: "City Break", description: "Discover urban adventures.", imageName: "building.2.fill"),
                SwipeableCard(title: "Forest Camping", description: "Connect with nature.", imageName: "leaf.fill"),
                SwipeableCard(title: "Desert Safari", description: "Adventure in the dunes.", imageName: "sun.max.fill")
            ]),
            SwipeableCardDataSet(name: "Fun Facts", cards: [
                SwipeableCard(title: "Did You Know?", description: "Honey never spoils.", imageName: "lightbulb.fill"),
                SwipeableCard(title: "Awesome Fact", description: "A group of owls is called a parliament.", imageName: "lightbulb.fill"),
                SwipeableCard(title: "True Story", description: "The shortest war in history lasted 38 minutes.", imageName: "lightbulb.fill")
            ])
        ]

    //POPUP SCENARIOS
    static let popupScenarios: [PopupScenario] = [
            PopupScenario(name: "Basic Feedback", popups: [
                PopupMessage(title: "Success!", message: "Operation completed.", type: .success),
                PopupMessage(title: "Error!", message: "Something failed.", type: .error, duration: 5.0),
                PopupMessage(title: "Info", message: "Important update.", type: .info, duration: nil)
            ]),
            PopupScenario(name: "Specific Examples", popups: [
                PopupMessage(title: "Warning!", message: "Low battery.", type: .warning, duration: 3.0),
                PopupMessage(title: "New Feature", message: "Check out our latest update!", type: .info, duration: 4.0),
                PopupMessage(title: "Account Frozen", message: "Please contact support immediately.", type: .error, duration: nil)
            ])
        ]
    
}
