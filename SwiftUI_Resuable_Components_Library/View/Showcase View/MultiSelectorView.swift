//
//  MultiSelectorView.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import Foundation
import SwiftUI

struct MultiSelectorShowcaseView: View {
    @StateObject var viewModel = MultiSelectorViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Multi-Selector Demo")
                .font(.largeTitle)
                .bold()

            Picker("Select Data Set", selection: $viewModel.selectedDataSet) {
                ForEach(viewModel.allDataSets, id: \.id) { dataSet in
                    Text(dataSet.name).tag(dataSet)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            Text("Selected Items:")
                .font(.headline)
            Text(viewModel.currentSelectionText)
                .font(.subheadline)
                .italic()
                .padding(.horizontal)
                .multilineTextAlignment(.center)
            
            MultiSelectorComponent(
                items: viewModel.availableItems,
                selectedItems: $viewModel.selectedItems,
                onToggle: { item in
                    viewModel.toggleSelection(for: item)
                }
            )
        }
        .padding()
        .navigationTitle("Multi-Selector")
        .navigationBarTitleDisplayMode(.inline)
    }
}
