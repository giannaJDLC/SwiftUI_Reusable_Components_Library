//
//  AppDataService.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import SwiftUI

class AppDataService {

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


}
