//
//  SwipeCardViewModel.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import Foundation
import Combine

class SwipeableCardViewModel: ObservableObject {
    @Published var cards: [SwipeableCard] = []
    @Published var likedCards: [SwipeableCard] = []
    @Published var dislikedCards: [SwipeableCard] = []
    
    @Published var selectedDataSet: SwipeableCardDataSet
    let allDataSets: [SwipeableCardDataSet] = AppDataService.swipeCardDataSets

    private var initialCards: [SwipeableCard] = []
    
    private var cancellables = Set<AnyCancellable>()

    init() {
        self.selectedDataSet = allDataSets.first!
        
        $selectedDataSet
            .sink { [weak self] newDataSet in
                self?.loadCards(from: newDataSet)
            }
            .store(in: &cancellables)
    }

    private func loadCards(from dataSet: SwipeableCardDataSet) {
        self.initialCards = dataSet.cards
        resetCards()
    }

    func swipeCard(card: SwipeableCard, direction: SwipeDirection) {
        if let index = cards.firstIndex(where: { $0.id == card.id }) {
            cards.remove(at: index)

            if direction == .right {
                likedCards.append(card)
            } else {
                dislikedCards.append(card)
            }
        }
    }
    
    func resetCards() {
        likedCards.removeAll()
        dislikedCards.removeAll()
        cards = initialCards.shuffled()
    }
    
    enum SwipeDirection {
        case left, right
    }
    
}
