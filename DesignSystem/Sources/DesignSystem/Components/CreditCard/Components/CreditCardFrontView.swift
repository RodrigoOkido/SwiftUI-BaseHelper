//
//  CreditCardFrontView.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 26/06/26.
//
import SwiftUI

struct CreditCardFrontView: View {
    
    // MARK: - Property Wrappers
    @Binding private var accountNumber: String
    @Binding private var accountHolder: String
    @Binding private var expirationDate: String

    // MARK: - Computed Properties
    private var accountNumberValue: String {
        accountNumber.isEmpty ? "1234  5678  9012  3456" : accountNumber
    }
    private var accountHolderValue: String {
        accountHolder.isEmpty ? "John Doe" : accountHolder
    }
    private var expirationDateValue: String {
        expirationDate.isEmpty ? "01 / 99" : expirationDate
    }
    
    // MARK: - Initializer
    init(accountNumber: Binding<String>,
         accountHolder: Binding<String>,
         expirationDate: Binding<String>
    ) {
        self._accountNumber = accountNumber
        self._accountHolder = accountHolder
        self._expirationDate = expirationDate
    }
    
    // MARK: - Content
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: CornerRadius.lg)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.13, green: 0.13, blue: 0.28), Color(red: 0.25, green: 0.1, blue: 0.45)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    RoundedRectangle(cornerRadius: CornerRadius.nano)
                        .fill(
                            LinearGradient(
                                colors: [Color(red: 0.85, green: 0.72, blue: 0.35), Color(red: 0.95, green: 0.85, blue: 0.55)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 42, height: 32)
                        .overlay(
                            RoundedRectangle(cornerRadius: CornerRadius.nano)
                                .stroke(.yellow.opacity(OpacityLevel.medium), lineWidth: 0.5)
                        )
                    Spacer()
                    HStack(spacing: -10) {
                        Circle()
                            .fill(Color.red.opacity(0.85))
                            .frame(width: 30, height: 30)
                        Circle()
                            .fill(Color.orange.opacity(0.85))
                            .frame(width: 30, height: 30)
                    }
                }
                Spacer()
                Text(accountNumberValue)
                    .font(.system(size: 17, weight: .medium, design: .monospaced))
                    .foregroundStyle(AppColor.textWhite.color.opacity(OpacityLevel.almostSolid))
                    .tracking(2)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                Spacer().frame(height: 18)

                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: StackSpacing.nano) {
                        Text("CARD HOLDER", bundle: .module)
                            .font(.system(size: 9, weight: .medium))
                            .foregroundStyle(AppColor.textWhite.color.opacity(OpacityLevel.medium))
                        Text(accountHolderValue)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(AppColor.textWhite.color.opacity(OpacityLevel.almostSolid))
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 3) {
                        Text("EXPIRES", bundle: .module)
                            .font(.system(size: 9, weight: .medium))
                            .foregroundStyle(AppColor.textWhite.color.opacity(OpacityLevel.medium))
                        Text(expirationDateValue)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(AppColor.textWhite.color.opacity(OpacityLevel.almostSolid))
                    }
                }
            }
            .padding(InsetSpacing.xl)
        }
        .aspectRatio(CreditCardLayout.aspectRatio, contentMode: .fit)
        .frame(maxWidth: CreditCardLayout.maxWidth)
        .shadow(color: .black.opacity(OpacityLevel.semiTransparent), radius: 24, y: 12)
    }
}

#Preview {
    CreditCardFrontView(accountNumber: .constant("4512 3456 7890 1234"),
                        accountHolder: .constant("John Doe"),
                        expirationDate: .constant("08/28"))
}

