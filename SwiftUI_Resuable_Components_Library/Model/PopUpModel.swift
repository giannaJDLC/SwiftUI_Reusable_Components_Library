//
//  PopUpModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//
import SwiftUI

//POPUP SCENARIO
struct PopupScenario: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let popups: [PopupMessage]
    
    static func == (lhs: PopupScenario, rhs: PopupScenario) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

//POPUP Message model
struct PopupMessage: Identifiable, Equatable {
    let id: UUID
    let title: String
    let message: String
    let type: PopupType
    let duration: TimeInterval? // Optional: self-dismissal
    
    init(id: UUID = UUID(), title: String, message: String, type: PopupType, duration: TimeInterval? = nil) {
           self.id = id
            self.title = title
            self.message = message
            self.type = type
            self.duration = duration
        }
    
    enum PopupType: String {
        case success, error, info, warning
        
        var accentColor: Color {
            switch self {
            case .success: return .green
            case .error: return .red
            case .info: return .blue
            case .warning: return .orange
            }
        }
    }
}


