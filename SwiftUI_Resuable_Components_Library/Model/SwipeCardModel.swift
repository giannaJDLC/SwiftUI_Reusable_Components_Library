//
//  SwipeCardModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import SwiftUI

//Individual Card
struct SwipeableCard: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let description: String
    let imageName: String
}

//Data-Set
struct SwipeableCardDataSet: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let cards: [SwipeableCard]
}
