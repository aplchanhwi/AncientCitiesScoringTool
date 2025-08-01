//
//  Player.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/18/25.
//

import Foundation
struct Player: Identifiable {
    let id = UUID()
    var name: String
    
    init(name: String){
        self.name = name
    }
    
    // 지역별 카드 정보
    struct Expedition {
        var investmentCard: Int = 0 // 투자 카드 0~3
        var numberCards: Set<Int> = [] // 숫자 카드 2~10
        
        var score: Int {
            guard !numberCards.isEmpty else { // numberCards 없이 투자 카드만 넣으면 -20 * 투자카드의 배수
                if investmentCard >= 1 { return -20 * (investmentCard + 1) }
                return 0
            }
            let sum = numberCards.reduce(0, +)
            
            if numberCards.count >= 8 { // numberCards의 수가 8장 이상이면 + 20점
                return ((sum - 20) * (investmentCard + 1) + 20)
            }
            return (sum - 20) * (investmentCard + 1)
        }
    }
    
    mutating func resetExpedition() {
        expeditions.keys.forEach { color in
            expeditions[color]?.investmentCard = 0
            expeditions[color]?.numberCards = []
        }
    }
    
    var expeditions: [ColorType: Expedition] = [
        .yellow:Expedition(),
        .blue:Expedition(),
        .red:Expedition(),
        .white:Expedition(),
        .green:Expedition(),
        .black:Expedition(),
    ]
    
    var totalScore: Int {
        expeditions.values.map{$0.score}.reduce(0, +)
    }
    
}
enum ColorType: String, CaseIterable {
    case yellow, blue, red, white, green, black
}
