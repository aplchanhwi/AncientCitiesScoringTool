//
//  ContentView.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/12/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    
    @State var players: [Player] = [
        Player(name: "player1"),
        Player(name: "player2")]
    var body: some View {
        
        GeometryReader { geometry in
            ZStack(alignment: .topTrailing){
                Image("Board")
                    .resizable()
                    .ignoresSafeArea()
                VStack(spacing: 0){
                    Spacer()
                    HStack(spacing: 0) {
                        VStack{
                            RegionGridView(players: $players)
                        }
                        .frame(width: geometry.size.width * 2/3)
                        .clipped()
                        
                        
                        // 🔸 오른쪽 1/3 영역: 점수 표시용 (지금은 빈 공간)
                        VStack {
                            ScoreView(players: $players)
                        }
                        .frame(width: geometry.size.width * 1/3)
                        .background(Color.white.opacity(0.2) .edgesIgnoringSafeArea(.top) )
                        .cornerRadius(20)
                        .padding(.trailing, 10)
                        Spacer()
                    }
                    .padding(.top, geometry.safeAreaInsets.top)
                }
            }
        }
    }
}



#Preview(traits: .landscapeRight) {
    ContentView()
    
}
