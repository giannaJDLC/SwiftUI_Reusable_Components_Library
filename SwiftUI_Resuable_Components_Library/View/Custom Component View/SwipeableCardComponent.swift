//
//  SwipeCardComponent.swift
//  SwiftUI_Resuable_Components_Library
//
//  Created by Gianna Jolibeth on 11/25/25.
//

import SwiftUI

struct SwipeableCardComponent: View {
    let card: SwipeableCard
    var onSwipe: (SwipeableCardViewModel.SwipeDirection) -> Void

    @State private var offset: CGSize = .zero
    @State private var color: Color = .black

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(color)
                .shadow(radius: 5)
                .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.6), lineWidth: 2)
                    )
            
            VStack {
                Image(systemName: card.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .foregroundColor(.white)
                    .padding(.bottom, 10)
                
                Text(card.title)
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)
                
                Text(card.description)
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
        }
        .frame(height: 350)
        .offset(offset)
        .rotationEffect(.degrees(Double(offset.width / 20)))
        .gesture(
            DragGesture()
                .onChanged { gesture in
                    offset = gesture.translation
                    //if Swipe Right (Like) Color changes green
                    if offset.width > 0 {
                        color = .green.opacity(0.8)
                        //if Swipe Left (Dislike) Color changes red
                    } else if offset.width < 0 {
                        color = .red.opacity(0.8)
                    } else {
                        color = .black
                    }
                }
                .onEnded { gesture in
                    if gesture.translation.width > 100 {
                        onSwipe(.right)
                    } else if gesture.translation.width < -100 {
                        onSwipe(.left)
                    }
                    offset = .zero
                    color = .black
                }
        )
        .animation(.spring(), value: offset)
        .animation(.easeOut, value: color)
    }
}
