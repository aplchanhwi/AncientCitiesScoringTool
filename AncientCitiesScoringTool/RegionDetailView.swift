//
//  RegionDetailView.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/16/25.
//

import SwiftUI

struct RegionDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedPlayerIndex: Int = 0
    @State private var selectedNumbers = Set<Int>()
    @Binding var players: [Player]
    
    let imageName: String
    var currentRegion: ColorType {
        ColorType(rawValue: imageName.replacingOccurrences(of: "Region", with: "").lowercased()) ?? .yellow
    }
    
    func toggleNumber(_ number: Int){
        if selectedNumbers.contains(number){
            selectedNumbers.remove(number)
        } else {
            selectedNumbers.insert(number)
        }
        saveSelectedNumbers()
    }
    private func saveSelectedNumbers() {
        let playerIndex = selectedPlayerIndex
        let region = currentRegion
        players[selectedPlayerIndex].expeditions[currentRegion]?.numberCards = selectedNumbers
        print("\(playerIndex)번 플레이어의 \(region)지역에 \(selectedNumbers)를 선택했습니다.")
        print("\(players[selectedPlayerIndex].expeditions[currentRegion]?.numberCards ?? [123123123])")
    }
    private func updateSelectedNumbers() {
        selectedNumbers = players[selectedPlayerIndex].expeditions[currentRegion]?.numberCards ?? []
        print("updateSelectedNumbers: \(selectedNumbers)")
    }
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .topTrailing){
                HStack(){
                    VStack(alignment: .center){
                        Spacer()
                        Spacer()
                        Spacer()
                        Image(imageName)
                            .resizable()
                            .cornerRadius(20)
                        
                    }
                    //                    .background(Color.green.opacity(0.5))
                    .frame(maxWidth: geometry.size.width * 0.45, maxHeight: .infinity)
                    
                    VStack(spacing: 10){
                        Spacer()
                        PlayerTabView(selectedPlayerIndex: $selectedPlayerIndex,
                                      players: players)
                        .frame(maxWidth: geometry.size.width * 0.4)
                        
                        InvestmentCardTabView(
                            selectedInvestmentCard: Binding(
                                get: { players[selectedPlayerIndex].expeditions[currentRegion]?.investmentCard ?? 0 },
                                set: { players[selectedPlayerIndex].expeditions[currentRegion]?.investmentCard = $0 }
                            )
                        )
                        .frame(maxWidth: geometry.size.width * 0.4)
                        
                        LazyVGrid(
                            columns:
                                Array(
                                    repeating: GridItem(.flexible(
                                        minimum: 0,
                                        maximum: .infinity)
                                    ),
                                           count: 3),
                            spacing: 10
                        ){
                            ForEach(2...10, id: \.self){ number in
                                NumberButtonView(
                                    number: number,
                                    isSlected: selectedNumbers.contains(number),
                                    action: {toggleNumber(number)}
                                )
                                
                            }
                        }
                        .frame(maxWidth: geometry.size.width * 0.4)
                        
                        Spacer()
                    }
                    .frame(maxWidth: geometry.size.width * 0.55)

                }
                
                VStack(){
                    Button(action: {
                        dismiss()
                    }){
                        Image(systemName: "xmark.circle")
                            .font(.system(size: 30))
                            .foregroundColor(.black)
                            .padding(.top)
                        
                    }
                }.frame(maxWidth: geometry.size.width * 1/20)
                    
            }
            .onAppear { updateSelectedNumbers() }
            .onChange(of: selectedPlayerIndex) { updateSelectedNumbers() }
        }
        .background(Color.white.opacity(0.5)) // black으로 바꿔보기
    }
}

#Preview(traits: .landscapeRight) {
    RegionDetailView(
        players: .constant([
            Player(name: "player1"),
            Player(name: "player2")
        ]),
        imageName: "YellowRegion"
    )
}
