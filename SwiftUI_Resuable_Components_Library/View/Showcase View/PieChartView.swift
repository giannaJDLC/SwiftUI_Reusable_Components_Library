//
//  PieChartView.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import SwiftUI

struct PieChartShowcaseView: View {
    @StateObject var viewModel = PieChartViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text(viewModel.title)
                .multilineTextAlignment(.center)
                .font(.largeTitle)
                .bold()
            
            if viewModel.subtitle != "" {
                Text(viewModel.subtitle)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Picker("Select Data Set", selection: $viewModel.selectedDataSet) {
                ForEach(viewModel.allDataSets, id: \.id) { dataSet in
                    Text(dataSet.name).tag(dataSet)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            Text("Total: \(viewModel.totalValue, specifier: "%.2f")")
                .font(.headline)
            
            //Pie-Chart
            PieChartComponent(segments: viewModel.chartSegments)
                .frame(width: 250, height: 250)
                .padding()
            
            //Legend
            VStack(alignment: .leading) {
                ForEach(viewModel.chartSegments) { segment in
                    HStack {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(segment.color)
                            .frame(width: 20, height: 20)
                        Text("\(segment.name): \(segment.value, specifier: "%.1f")")
                    }
                }
            }
            
            Button("Refresh Data") {
                viewModel.refreshData()
            }
            .buttonStyle(.borderedProminent)
            .padding(.top)

            Spacer()
        }
        .padding()
        .navigationTitle("Pie Chart")
        .navigationBarTitleDisplayMode(.inline)
    }
}
