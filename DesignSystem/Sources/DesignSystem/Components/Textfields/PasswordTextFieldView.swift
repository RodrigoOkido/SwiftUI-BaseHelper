//
//  PasswordTextFieldView.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 14/05/26.
//
import SwiftUI

/// Textfield used to provide secure input informations like passwords.
///
/// Usage example:
/// ```swift
///     PasswordTextField(style: .bordered,
///                     fieldName: "Password",
///                     placeholder: "Your password",
///                     textContent: .constant(""))
/// ```
public struct PasswordTextFieldView: CustomTextField, View {
    
    // MARK: - Property Wrappers
    @AppStorage("isDarkMode") private var isDarkMode = false
    @FocusState public var isFocused: Bool
    @Binding public var textContent: String
    @State public var shouldShowPassword: Bool

    // MARK: - Public Properties
    public var style: TextfieldStyle
    public var fieldName: LocalizedStringKey
    public var placeholder: LocalizedStringKey
    
    // MARK: - Computed Properties
    private var borderColor: Color {
        isFocused ? AppColor.borderSecondary.color : AppColor.borderPrimary.color
    }
    
    // MARK: - Initializer
    public init(
         style: TextfieldStyle,
         fieldName: LocalizedStringKey,
         placeholder: LocalizedStringKey,
         textContent: Binding<String>) {
        self.style = style
        self.fieldName = fieldName
        self.placeholder = placeholder
        self.shouldShowPassword = false
        self._textContent = textContent
    }
    
    // MARK: - Content
    public var body: some View {
        VStack(alignment: .leading) {
            Text(fieldName)
                .bold()
                .accessibilityLabel(fieldName)
                .accessibilityAddTraits(.isStaticText)
            HStack(spacing: StackSpacing.quark) {
                
                if shouldShowPassword {
                    TextField(placeholder,
                              text: $textContent,
                              axis: .vertical
                    )
                    .focused($isFocused)
                    .padding(.horizontal, InsetSpacing.quark)
                    .accessibilityLabel(placeholder)
                    .accessibilityHint(Text("Insert your password", bundle: .module))
                    
                    Spacer()
                    Image(systemName: "eye")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: IconSize.xs, height: IconSize.xs)
                        .onTapGesture {
                            shouldShowPassword = false
                        }
                        .accessibilityLabel(Text("Hide password", bundle: .module))
                        .accessibilityAddTraits(.isButton)
                } else {
                    SecureField(placeholder, text: $textContent)
                        .focused($isFocused)
                        .padding(.horizontal, InsetSpacing.quark)
                    Spacer()
                    Image(systemName: "eye.slash")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: IconSize.xs, height: IconSize.xs)
                        .onTapGesture {
                            shouldShowPassword = true
                        }
                        .accessibilityLabel(Text("Show password", bundle: .module))
                        .accessibilityAddTraits(.isButton)
                }

            }
            .padding()
            .overlay(styleOverlay)
            .animation(.easeInOut(duration: 0.2), value: isFocused)
        }
    }
    
    @ViewBuilder
    private var styleOverlay: some View {
        switch style {
        case .bordered:
            RoundedRectangle(cornerRadius: CornerRadius.sm)
                .stroke(borderColor, lineWidth: 0.5)
        case .underline:
            VStack {
                Spacer()
                Rectangle()
                    .frame(height: 0.5)
                    .foregroundStyle(borderColor)
            }
        case .none:
            EmptyView()
        }
    }
}

#Preview {
    PasswordTextFieldView(style: .bordered,
                    fieldName: "Password",
                    placeholder: "Your password",
                    textContent: .constant(""))
    PasswordTextFieldView(style: .underline,
                      fieldName: "Password",
                      placeholder: "Your password",
                      textContent: .constant(""))
    PasswordTextFieldView(style: .none,
                      fieldName: "Password",
                      placeholder: "Your password",
                      textContent: .constant(""))
}
