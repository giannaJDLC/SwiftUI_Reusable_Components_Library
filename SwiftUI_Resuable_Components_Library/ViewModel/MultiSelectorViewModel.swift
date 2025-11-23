//
//  MultiSelectorViewModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import Foundation
import Combine

class MultiSelectorViewModel: ObservableObject {
    @Published var availableItems: [SelectableItem] = []
    @Published var selectedItems: Set<SelectableItem> = []
    @Published var currentSelectionText: String = "No items selected."
    
   
    @Published var selectedDataSet: MultiSelectorDataSet 
    

    let allDataSets: [MultiSelectorDataSet] = AppDataService.multiSelectorDataSets

    private var cancellables = Set<AnyCancellable>()

    init() {
        self.selectedDataSet = allDataSets.first!
        
        //listen for changes in selected data set
        $selectedDataSet
            .sink { [weak self] newDataSet in
                self?.loadAvailableItems(from: newDataSet)
            }
            .store(in: &cancellables)

        //listen for changes in selected items within data set so we can display the selected items as a string 
        $selectedItems
            .map { items -> String in
                if items.isEmpty {
                    return "No items selected."
                } else {
                    return items.map { $0.name }.joined(separator: ", ")
                    }
            }
            .sink { [weak self] text in
                self?.currentSelectionText = text
            }
            .store(in: &cancellables)
    }

    private func loadAvailableItems(from dataSet: MultiSelectorDataSet) {
        availableItems = dataSet.items
        selectedItems.removeAll()
    }

    func toggleSelection(for item: SelectableItem) {
            if selectedItems.contains(item) {
                selectedItems.remove(item)
            } else {
                selectedItems.insert(item)
            }
        }
        
        func resetSelection() {
            selectedItems.removeAll()
        }
    }
