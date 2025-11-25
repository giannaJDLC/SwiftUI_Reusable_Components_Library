//
//  SwipeCardView.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import SwiftUI

struct SwipeableCardShowcaseView: View {
    @StateObject var viewModel = SwipeableCardViewModel()

    var body: some View {
        VStack(spacing: 20) {
            Text("Swipeable Cards Demo")
                .font(.largeTitle)
                .bold()

            Picker("Select Data Set", selection: $viewModel.selectedDataSet) {
                ForEach(viewModel.allDataSets, id: \.id) { dataSet in
                    Text(dataSet.name).tag(dataSet)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            Text("Liked: \(viewModel.likedCards.count) | Disliked: \(viewModel.dislikedCards.count)")
                .font(.headline)

            ZStack {
                if viewModel.cards.isEmpty {
                    Text("No more cards. Tap Reset to play again!")
                        .font(.title2)
                        .foregroundColor(.secondary)
                } else {
                    ForEach(viewModel.cards.reversed()) { card in
                        SwipeableCardComponent(card: card) { direction in
                            viewModel.swipeCard(card: card, direction: direction)
                        }
                        .offset(x: 0, y: CGFloat(viewModel.cards.firstIndex(where: { $0.id == card.id }) ?? 0) * -10)
                        .scaleEffect(1 - CGFloat(viewModel.cards.firstIndex(where: { $0.id == card.id }) ?? 0) * 0.05)
                        .rotationEffect(.degrees(Double(viewModel.cards.firstIndex(where: { $0.id == card.id }) ?? 0) * 2))
                    }
                }
            }
            .frame(height: 400)
            .padding(.horizontal)

            Button("Reset Cards") {
                viewModel.resetCards()
            }
            .buttonStyle(.borderedProminent)
            .padding(.top)

            Spacer()
        }
        .padding()
        .navigationTitle("Swipeable Cards")
        .navigationBarTitleDisplayMode(.inline)
    }
}
