//
//  NumberButtonView.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/19/25.
//

import SwiftUI

struct NumberButtonView: View {
    let number: Int
    let isSlected: Bool
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text("\(number)")
                .font(.title)
                .frame(maxWidth: .infinity, minHeight: 60)
                .background(isSlected ? Color.yellow : Color.black.opacity(0.1 ))
                .cornerRadius(10)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NumberButtonView(
        number: 2, isSlected: true, action: {}
    )
}
