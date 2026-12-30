//
//  CreditCardView.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 26/06/26.
//
import SwiftUI

/// A credit card that flips in 3D on tap, revealing the back (CVV side).
/// Uses rotation3DEffect with a FlipModifier that auto-hides each face
/// at the 90° midpoint for a seamless two-sided effect.
public struct CreditCardView: View {
    
    // MARK: - Property Wrappers
    @Binding private var flipped: Bool
    @Binding private var accountNumber: String
    @Binding private var accountHolder: String
    @Binding private var expirationDate: String
    @Binding private var cvv: String
    
    // MARK: - Initializer
    public init(flipped: Binding<Bool>,
         accountNumber: Binding<String>,
         accountHolder: Binding<String>,
         expirationDate: Binding<String>,
         cvv: Binding<String>
    ) {
        self._flipped = flipped
        self._accountNumber = accountNumber
        self._accountHolder = accountHolder
        self._expirationDate = expirationDate
        self._cvv = cvv
    }
    
    public init(flipped: Binding<Bool> = .constant(false)) {
        self._flipped = flipped
        self._accountNumber = .constant("")
        self._accountHolder = .constant("")
        self._expirationDate = .constant("")
        self._cvv = .constant("")
    }

    // MARK: - Content
    public var body: some View {
        ZStack {
            CreditCardFrontView(accountNumber: $accountNumber,
                                accountHolder: $accountHolder,
                                expirationDate: $expirationDate)
                .modifier(FlipModifier(angle: flipped ? 180 : 0))

            CreditCardBackView(cvv: $cvv)
                .modifier(FlipModifier(angle: flipped ? 0 : -180))
        }
        .animation(.spring(response: 0.95,
                           dampingFraction: 0.98),
                   value: flipped)
        .onTapGesture { flipped.toggle() }
    }
}

/// Shared by both faces so they always match while flipping. The card shrinks on
/// narrow screens, keeping its proportions.
enum CreditCardLayout {
    static let maxWidth: CGFloat = 340
    static let aspectRatio: CGFloat = 340 / 210
}

#Preview {
    CreditCardView(flipped: .constant(false),
                   accountNumber: .constant("1234 5678 9012 3456"),
                   accountHolder: .constant("John Doe"),
                   expirationDate: .constant("01/99"),
                   cvv: .constant("123")
    )
}
