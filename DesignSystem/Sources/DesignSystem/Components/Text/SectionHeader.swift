//
//  SectionHeader.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 01/01/27.
//
import SwiftUI

/// A small, uppercase title used to introduce a group of related content.
///
/// Usage example:
/// ```swift
///     SectionHeader("Pickers")
/// ```
public struct SectionHeader: View {

    // MARK: - Private Properties

    /// The text of the header. Translated by the app, not by this package.
    private let title: LocalizedStringKey

    // MARK: - Initializer
    public init(_ title: LocalizedStringKey) {
        self.title = title
    }

    // MARK: - Content
    public var body: some View {
        Text(title)
            .font(.footnote)
            .fontWeight(.semibold)
            .foregroundStyle(AppColor.textGray.color)
            .textCase(.uppercase)
            .accessibilityAddTraits(.isHeader)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: StackSpacing.nano) {
        SectionHeader("Section title")
        Text("Content of the section")
    }
    .padding()
}
