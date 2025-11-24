//
//  MultiSelectorModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/22/25.
//

import Foundation

//selection
struct SelectableItem: Identifiable, Hashable {
    let id = UUID()
    let name: String
}


//Data Set 
struct MultiSelectorDataSet: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let items: [SelectableItem]
}
