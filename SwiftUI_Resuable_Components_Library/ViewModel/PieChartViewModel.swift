//
//  PieChartViewModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//
import Foundation
import SwiftUI
import Combine

class PieChartViewModel: ObservableObject {
    @Published var chartSegments: [PieChartSegment] = []
    @Published var title: String = "Pie Chart Demo"
    @Published var subtitle: String = ""
    @Published var totalValue: Double = 0.0

    @Published var selectedDataSet: PieChartDataSet
    let allDataSets: [PieChartDataSet] = AppDataService.pieChartDataSets

    private var cancellables = Set<AnyCancellable>()

    init() {
        self.selectedDataSet = allDataSets.first!
        
        // Subscribe to changes in selectedDataSet && reload data
        $selectedDataSet
            .sink { [weak self] newDataSet in
                self?.loadChartData(from: newDataSet)
                self?.title =  "Demo: " + newDataSet.name
                self?.subtitle = ""
            }
            .store(in: &cancellables)

        // Subscribe to changes in chartSegments to update totalValue
        $chartSegments
            .map { segments in segments.reduce(0) { $0 + $1.value } }
            .sink { [weak self] newTotal in
                self?.totalValue = newTotal
            }
            .store(in: &cancellables)
    }

    private func loadChartData(from dataSet: PieChartDataSet) {
        chartSegments = dataSet.segments.map { originalSegment in
            PieChartSegment(name: originalSegment.name, value: originalSegment.value, color: originalSegment.color)
        }
    }
    
    func refreshData() {
        chartSegments = chartSegments.map { segment in
            PieChartSegment(
                name: segment.name,
                value: segment.value * Double.random(in: 0.8...1.2),
                color: segment.color
            )
        }
        self.subtitle = "Refreshed at \(Date().formatted(date: .omitted, time: .shortened))"
    }
}
