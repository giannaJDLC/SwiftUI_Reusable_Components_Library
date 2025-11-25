//
//  3DBarChartView.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import SwiftUI

struct ThreeDBarChartShowcaseView: View {
    @StateObject var viewModel = ThreeDBarChartViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text(viewModel.chartTitle)
                .font(.largeTitle)
                .bold()

            Picker("Select Data Set", selection: $viewModel.selectedDataSet) {
                ForEach(viewModel.allDataSets, id: \.id) { dataSet in
                    Text(dataSet.name).tag(dataSet)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            ThreeDBarChartComponent(dataPoints: viewModel.dataPoints)
                .frame(height: 300)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(10)
            
            Button("Shuffle Data") {
                viewModel.shuffleData()
            }
            .buttonStyle(.borderedProminent)
            .padding(.top)

            Spacer()
        }
        .padding()
        .navigationTitle("3D Bar Chart")
        .navigationBarTitleDisplayMode(.inline)
    }
}
