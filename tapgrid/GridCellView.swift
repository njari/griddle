//
//  GridCellView.swift
//  tapgrid
//
//  Created by Nubra Jarial on 29/11/25.
//


import SwiftUI

struct GridCellView: View {
    let index: Int
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: {
            onSelect()
        }) {
            Text("Cell \(index)")
                .padding()
                .frame(maxWidth: .infinity)
                .background(isSelected ? Color.blue.opacity(0.5) : Color.gray.opacity(0.3))
                .cornerRadius(8)
        }
    }
}

struct GridCellView_Previews: PreviewProvider {
    static var previews: some View {
        GridCellView(index: 0, isSelected: false, onSelect: { })
            .previewLayout(.sizeThatFits)
            .padding()
    }
}
