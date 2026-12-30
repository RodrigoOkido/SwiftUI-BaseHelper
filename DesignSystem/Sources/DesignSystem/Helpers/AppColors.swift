//
//  AppColors.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 29/12/26.
//
import SwiftUI

public enum AppColor {
    
    // MARK: - Backgrounds
    
    // View
    case backgroundPrimary
    case backgroundSecondary
    case backgroundWhite
    case backgroundBlack
    case backgroundOrange
    case backgroundPurple
    case backgroundGreen
    case backgroundGray
    case backgroundBlue
    case backgroundYellow
    case backgroundClear
    
    // Buttons
    case buttonBackgroundPrimary
    case buttonBackgroundSuccess
    case buttonBackgroundWarning
    case buttonBackgroundDanger
    
    // Borders
    case borderPrimary
    case borderSecondary
    
    // MARK: - Texts

    // Texts
    case textPrimary
    case textSecondary
    case textBlack
    case textWhite
    case textGray
    
    public var color: Color {
        switch self {
        case .backgroundPrimary:  Color.adaptive(light: .white, dark: .black)
        case .backgroundSecondary: Color.adaptive(light: .lightGray, dark: .darkGray)
        case .backgroundWhite: .white
        case .backgroundBlack: .black
        case .backgroundOrange: .orange
        case .backgroundPurple: .purple
        case .backgroundGreen: .green
        case .backgroundGray: .gray
        case .backgroundBlue: .blue
        case .backgroundYellow: .yellow
        case .backgroundClear: .clear
        case .buttonBackgroundPrimary: .orange
        case .buttonBackgroundSuccess: .green
        case .buttonBackgroundWarning: .yellow
        case .buttonBackgroundDanger: .red
        case .textPrimary: Color.adaptive(light: .black, dark: .white)
        case .textSecondary: Color.adaptive(light: .cyan, dark: .blue)
        case .textBlack: .black
        case .textWhite: .white
        case .textGray: .gray
        case .borderPrimary: Color.adaptive(light: .white, dark: .black)
        case .borderSecondary: .orange
        }
    }
}
