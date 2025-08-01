//
//  InvestmentCardTabView.swift
//  AncientCitiesScoringTool
//
//  Created by 강찬휘 on 7/19/25.
//

import SwiftUI

struct InvestmentCardTabView: View {
    @Binding var selectedInvestmentCard: Int
    
    var body: some View {
        Picker("select investment card", selection: $selectedInvestmentCard) {
            Text("0").tag(0)
            Text("1").tag(1)
            Text("2").tag(2)
            Text("3").tag(3)
        }
        .pickerStyle(SegmentedPickerStyle())
    }
}

#Preview {
    InvestmentCardTabView(selectedInvestmentCard: .constant(0))
}
