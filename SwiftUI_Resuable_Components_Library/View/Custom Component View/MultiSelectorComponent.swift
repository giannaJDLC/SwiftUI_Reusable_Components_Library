//
//  MultiSelectorComponent.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/23/25.
//

import SwiftUI

struct MultiSelectorComponent: View {
    let items: [SelectableItem]
    @Binding var selectedItems: Set<SelectableItem> 
    let onToggle: (SelectableItem) -> Void

    var body: some View {
        List {
            ForEach(items) { item in
                Button(action: {
                    onToggle(item)
                }) {
                    HStack {
                        Text(item.name)
                            .foregroundColor(.primary)
                        Spacer()
                        if selectedItems.contains(item) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.accentColor)
                        } else {
                            Image(systemName: "circle")
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
    }
}
