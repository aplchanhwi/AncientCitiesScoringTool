//
//  RegionGridView.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/16/25.
//

import SwiftUI

struct RegionGridView: View {
    let regionSize = CGSize(width: 150, height: 167)
    let regionImages = ["YellowRegion", "WhiteRegion", "BlueRegion", "GreenRegion", "RedRegion","BlackRegion" ]
    @Binding var players: [Player]
    @State private var selectedImageName: String? = nil
    var body: some View {
        VStack{
            Spacer()
            LazyVGrid(
                columns: [
                    GridItem(.fixed(regionSize.width), spacing: 20),
                    GridItem(.fixed(regionSize.width), spacing: 20),
                    GridItem(.fixed(regionSize.width))
                ],
                spacing: 20
            ) {
                ForEach(regionImages, id: \.self) { imageName in
                    Button(action: {
                        selectedImageName = imageName
                    }) {
                        Image(imageName)
                            .resizable()
                            .frame(width: regionSize.width, height: regionSize.height)
                            .cornerRadius(10)
                    }
                }
            }
            Spacer()
        }
        .sheet(item: $selectedImageName) { imageName in
            ZStack{
                Color.black.opacity(0.3)
                    .ignoresSafeArea(edges: .all)
                RegionDetailView(players: $players, imageName: imageName)
                    .transition(.scale.combined(with: .opacity))
            }
            .presentationBackground(.clear)
        }
    }
}
extension String: Identifiable {
    public var id: String { self }
}
#Preview(traits: .landscapeRight) {
    RegionGridView(players: .constant([
        Player(name: "player1"),
        Player(name: "player2"),
    ]))
}
