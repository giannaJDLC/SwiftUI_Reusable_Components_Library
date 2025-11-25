//
//  PopUpView.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import SwiftUI

struct CustomPopupShowcaseView: View {
    @StateObject var viewModel = CustomPopupViewModel()

    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                Text("Custom Pop-up System Demo")
                    .font(.largeTitle)
                    .bold()
                
                Picker("Select Scenario", selection: $viewModel.selectedScenario) {
                    ForEach(viewModel.allScenarios, id: \.id) { scenario in
                        Text(scenario.name).tag(scenario)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                Text("Tap buttons below to trigger pop-ups from the '\(viewModel.selectedScenario.name)' scenario.")
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                
                
                ForEach(viewModel.selectedScenario.popups) { popup in
                    Button("Show \(popup.type.rawValue.capitalized) Pop-up (\(popup.duration == nil ? "Manual" : "\(Int(popup.duration!))s"))") {
                        viewModel.triggerPopup(popup: popup)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(popup.type.accentColor)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Pop-up System")
            .navigationBarTitleDisplayMode(.inline)
            
            if let popup = viewModel.currentPopup {
                CustomPopupView(popup: popup, onDismiss: viewModel.dismissPopup)
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .animation(.spring(), value: popup)
            }
        }
    }
}
