//
//  ScoreView.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/16/25.
//

import SwiftUI

struct ScoreView: View {
    @Binding var players: [Player]
    var body: some View {
        Spacer()
        Text(players[0].name)
            .font(.largeTitle)
            .foregroundColor(.white)
        Text(String(players[0].totalScore))
            .font(.title)
            .foregroundColor(.white)
        Spacer()
        Button(action: {
            players[0].resetExpedition()
            players[1].resetExpedition()
        }) {
            Text("Reset")
                .font(.title)
                .frame(maxWidth: .infinity, maxHeight: 50)
        }
        .buttonStyle(.bordered)
        .tint(Color.white)
        Spacer()
        Text(players[1].name)
            .font(.largeTitle)
            .foregroundColor(.white)
        Text(String(players[1].totalScore))
            .font(.title)
            .foregroundColor(.white)
        Spacer()
    }
        
}

#Preview(traits: .landscapeRight) {
    ScoreView(players: .constant([
        Player(name: "player1"),
        Player(name: "player2"),
    ]))
}
