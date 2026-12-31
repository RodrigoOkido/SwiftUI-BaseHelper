//
//  ExpandableCardView.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 26/05/25.
//
import SwiftUI

/// Expandable Card View. Receives an optional leading icon, a title, and a View as
/// expandable content. It provides flexibility to make anything within the hidden content.
///
/// Usage example:
/// ```swift
///     ExpandableCardView(
///         icon: Image(systemName: "globe"),
///         title: "Expandable Card"
///     ) {
///         VStack {
///             Text("This is the hidden content that appears
///             when the card is expanded. You can put any
///             information here that you want to show when the
///             user taps on the card.")
///                 .foregroundStyle(.black)
///                 .padding()
///         }
///     }
/// ```
public struct ExpandableCardView<Content: View>: View {
    
    // MARK: - Property Wrappers
    @State private var isExpanded = false
    
    // MARK: - Private Propeties
    
    /// Icon of the Card (Optional).
    private let icon: Image?
    
    /// Title of the card.
    private let title: LocalizedStringKey
    
    /// Adds a background color to the card. The color is used to the border, and for the
    /// not expanded card background. Adding a cool style to the accordion.
    private let backgroundColor: AppColor?
    
    /// Content of the expandable card. It expects a View to provide flexibility to the expandable content.
    private let innerContent: () -> Content
    
    // MARK: - Initializer
    public init(icon: Image? = nil,
                title: LocalizedStringKey,
                backgroundColor: AppColor? = nil,
                @ViewBuilder innerContent: @escaping () -> Content) {
        self.icon = icon
        self.title = title
        self.innerContent = innerContent
        self.backgroundColor = backgroundColor
    }
    
    // MARK: - Content
    public var body: some View {
        VStack(spacing: 0) {
            HStack {
                if let icon {
                    icon
                        .resizable()
                        .frame(width: IconSize.xxs, height: IconSize.xxs)
                        .foregroundStyle(AppColor.textBlack.color)
                        .accessibilityLabel(Text("Card icon", bundle: .module))
                        .accessibilityAddTraits(.isImage)
                }
                Text(title)
                    .font(.headline)
                    .foregroundStyle(AppColor.textBlack.color)
                    .accessibilityLabel(title)
                    .accessibilityValue(title)
                    .accessibilityAddTraits(.isStaticText)
                Spacer()
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .foregroundStyle(AppColor.backgroundBlack.color)
                    .accessibilityLabel(Text("Expands or Collapse icon", bundle: .module))
                    .accessibilityValue(Text(isExpanded ? "Expanded icon" : "Collapsed icon", bundle: .module))
                    .accessibilityAddTraits(.isImage)

            }
            .padding()
            .background(backgroundColor?.color.mix(with: .white, by: 0.75) ?? AppColor.backgroundWhite.color)
            .onTapGesture {
                withAnimation {
                    isExpanded.toggle()
                }
            }
            .accessibilityLabel(Text("Expandable Card", bundle: .module))
            .accessibilityAddTraits(.isButton)
            
            if isExpanded {
                VStack(spacing: 0) {
                    if let backgroundColor {
                        Divider()
                            .background(backgroundColor.color)
                    }
                    innerContent()
                        .transition(.opacity)
                }
            }
        }
        .background(AppColor.backgroundWhite.color)
        .clipShape(.rect(cornerRadius: CornerRadius.sm))
        .overlay(
            RoundedRectangle(cornerRadius: CornerRadius.sm)
                .stroke(backgroundColor?.color ?? AppColor.backgroundClear.color, lineWidth: 1)
        )
        .shadow(radius: 5)
    }
}

#Preview {
    ExpandableCardView(
        title: "Expandable Card",
    ) {
        VStack {
            Text("This is the hidden content that appears when the card is expanded. You can put any information here that you want to show when the user taps on the card.")
                .foregroundStyle(AppColor.textBlack.color)
                .padding()
        }
    }
    .padding()
    ExpandableCardView(
        icon: Image(systemName: "globe"),
        title: "Expandable Card",
        backgroundColor: AppColor.backgroundBlue
    ) {
        VStack {
            Text("This is the hidden content that appears when the card is expanded. You can put any information here that you want to show when the user taps on the card.")
                .foregroundStyle(AppColor.textBlack.color)
                .padding()
        }
    }
    .padding()
}
