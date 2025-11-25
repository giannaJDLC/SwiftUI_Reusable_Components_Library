//
//  3DBarChartViewModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import Foundation
import SwiftUI
import Combine

class ThreeDBarChartViewModel: ObservableObject {
    @Published var dataPoints: [BarChartDataPoint] = []
    @Published var chartTitle: String = "Annual Performance"
    
    @Published var selectedDataSet: BarChartDataSet
    let allDataSets: [BarChartDataSet] = AppDataService.barChartDataSets

    private var cancellables = Set<AnyCancellable>()

    init() {
        self.selectedDataSet = allDataSets.first!

        $selectedDataSet
            .sink { [weak self] newDataSet in
                self?.loadData(from: newDataSet)
                self?.chartTitle = newDataSet.name
            }
            .store(in: &cancellables)
    }

    private func loadData(from dataSet: BarChartDataSet) {
        dataPoints = dataSet.dataPoints
    }
    
    //iterate over original array so that the order of the data points is constant when values are shuffled
    func shuffleData() {
            let currentValues = dataPoints.map { $0.value }
            
            let shuffledValues = currentValues.shuffled()
            
            dataPoints = dataPoints.enumerated().map { (index, originalDp) in
                BarChartDataPoint(
                    label: originalDp.label,
                    value: shuffledValues[index] * Double.random(in: 0.7...1.3),
                    color: originalDp.color)
            }
            chartTitle = "\(selectedDataSet.name) (Shuffled)"
        }
}
