//
//  ButtonConfiguration.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 24/04/25.
//
import SwiftUI

public enum ButtonConfigurationStyle {
    
    case regular
    case success
    case warning
    case danger
    
    var font: Font {
        return .body
    }
    var backgroundColor: Color {
        switch self {
        case .regular: AppColor.buttonBackgroundPrimary.color
        case .success: AppColor.buttonBackgroundSuccess.color
        case .warning: AppColor.buttonBackgroundWarning.color
        case .danger: AppColor.buttonBackgroundDanger.color
        }
    }
    var iconColor: Color {
        switch self {
        case .regular: AppColor.backgroundWhite.color
        default: AppColor.backgroundClear.color
        }
    }
    var textColor: Color {
        return AppColor.textPrimary.color
    }
}

public enum ButtonHeight {
    case small
    case regular
    case big
    
    var size: CGFloat {
        switch self {
        case .small:
            return HeightSize.xxs
        case .regular:
            return HeightSize.xs
        case .big:
            return HeightSize.sm
        }
    }
}

public enum ButtonPadding {
    case xsmall
    case small
    case normal
    case large
    case extraLarge
    
    var value: CGFloat {
        switch self {
        case .xsmall:
            return InsetSpacing.xs
        case .small:
            return InsetSpacing.sm
        case .normal:
            return InsetSpacing.md
        case .large:
            return InsetSpacing.lg
        case .extraLarge:
            return InsetSpacing.xl
        }
    }
}

public enum ButtonCornerRadius {
    case small
    case normal
    case large
    
    var value: CGFloat {
        switch self {
        case .small:
            return CornerRadius.sm
        case .normal:
            return CornerRadius.md
        case .large:
            return CornerRadius.lg
        }
    }
}

public enum ButtonContentPosition {
    case leading
    case center
    case trailing
}
