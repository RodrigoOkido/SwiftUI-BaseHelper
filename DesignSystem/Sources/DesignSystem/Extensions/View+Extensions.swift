//
//  View+Extensions.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 01/01/27.
//
import SwiftUI

public extension View {
    
    func sectionHeader(_ title: LocalizedStringKey) -> some View {
        Text(title)
            .font(.footnote)
            .fontWeight(.semibold)
            .foregroundStyle(AppColor.textGray.color)
            .textCase(.uppercase)
    }
}
