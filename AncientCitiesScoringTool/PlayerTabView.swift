//
//  PlayerTabView.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/18/25.
//

import SwiftUI

struct PlayerTabView: View {
    @Binding var selectedPlayerIndex: Int // 0:player1, 1:player2
    var players: [Player]
    var body: some View {
        Picker("select Player", selection: $selectedPlayerIndex) {
            Text(players[0].name).tag(0)
            Text(players[1].name).tag(1)
        }
        .pickerStyle(SegmentedPickerStyle())
    }
}

//#Preview {
//    PlayerTabView()
//}
struct PlayerTabView_Previews: PreviewProvider {
    static var previews: some View {
        PlayerTabView(selectedPlayerIndex: .constant(0),
                      players: [
                          Player(name: "player1"),
                          Player(name: "player2")
                      ])
            .previewLayout(.sizeThatFits)
            .padding()
    }
}
