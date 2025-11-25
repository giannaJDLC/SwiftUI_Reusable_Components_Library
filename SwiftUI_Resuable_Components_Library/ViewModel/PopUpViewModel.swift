//
//  PopUpViewModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import Foundation
import Combine
import SwiftUI

class CustomPopupViewModel: ObservableObject {
    @Published var currentPopup: PopupMessage? = nil
    
    @Published var selectedScenario: PopupScenario
    let allScenarios: [PopupScenario] = AppDataService.popupScenarios

    private var dismissTimer: AnyCancellable?
    private var cancellables = Set<AnyCancellable>()

    init() {
        self.selectedScenario = allScenarios.first!
    }

    func showPopup(title: String, message: String, type: PopupMessage.PopupType, duration: TimeInterval? = 3.0) {
        dismissPopup()
        currentPopup = PopupMessage(title: title, message: message, type: type, duration: duration)
        
        if let duration = duration {
            dismissTimer = Just(false)
                            .delay(for: .seconds(duration), scheduler: RunLoop.main)
                            .sink { [weak self] _ in
                                self?.dismissPopup()
                            }
        }
    }

    func dismissPopup() {
        currentPopup = nil
        dismissTimer?.cancel()
    }
    
    func triggerPopup(popup: PopupMessage) {
        showPopup(title: popup.title, message: popup.message, type: popup.type, duration: popup.duration)
    }
}
