//
//  PopUpComponent.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import SwiftUI

struct CustomPopupView: View {
    let popup: PopupMessage
    let onDismiss: () -> Void

    var body: some View {
        VStack {
            Spacer()
            //PopUp
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(popup.title)
                        .font(.headline)
                        .foregroundColor(popup.type.accentColor)
                    Spacer()
                    Button(action: onDismiss) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                }
                Text(popup.message)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.ultraThickMaterial)
            .cornerRadius(15)
            .shadow(radius: 10)
            .padding(.horizontal)
            
            Spacer()
        }
        .edgesIgnoringSafeArea(.all)
    }
}
