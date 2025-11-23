//
//  ContentView.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/22/25.
//
//main screen
import SwiftUI

struct ContentView: View {
    
    let components: [ComponentType] = ComponentType.allCases

    var body: some View {
        NavigationView {
            List {
                ForEach(components) { componentType in
                    NavigationLink(destination: destinationView(for: componentType)) {
                        Text(componentType.displayName)
                            .font(.headline)
                            .padding(.vertical, 8)
                    }
                }
            }
            .navigationTitle("Component Library")
        }
    }
    
    @ViewBuilder
    private func destinationView(for componentType: ComponentType) -> some View {
        switch componentType {
        case .multiSelector:
            MultiSelectorShowcaseView().navigationTitle(componentType.displayName)
        case .pieChart:
            Text("Detail View for Pie Chart")
                .navigationTitle(componentType.displayName)
        case .threeDBarChart:
            Text("Detail View for 3D Bar Chart")
                .navigationTitle(componentType.displayName)
        case .swipeableCard:
            Text("Detail View for Swipeable Card")
                .navigationTitle(componentType.displayName)
        case .customPopup:
            Text("Detail View for Custom Pop-up System")
                .navigationTitle(componentType.displayName)
        }
    }
}

#Preview {
    ContentView()
}
