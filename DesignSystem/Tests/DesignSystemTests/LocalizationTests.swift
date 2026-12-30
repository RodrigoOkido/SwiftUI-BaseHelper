//
//  LocalizationTests.swift
//  DesignSystem
//
//  Created by Rodrigo Okido on 30/12/26.
//

import SwiftUI
import XCTest
@testable import DesignSystem

/// The package texts live in the package catalog, so a component that looks them up
/// in the main bundle renders the same English text in every language.
@MainActor
final class LocalizationTests: XCTestCase {

    // MARK: - Components
    func test_creditCardFrontView_whenLocaleIsPortuguese_rendersTranslatedText() throws {
        try assertIsTranslated(CreditCardFrontView(accountNumber: .constant("1234"),
                                                   accountHolder: .constant("John Doe"),
                                                   expirationDate: .constant("08/28")))
    }

    func test_creditCardBackView_whenLocaleIsPortuguese_rendersTranslatedText() throws {
        try assertIsTranslated(CreditCardBackView(cvv: .constant("123")))
    }

    func test_squareShapedToggleStyle_whenLocaleIsPortuguese_rendersTranslatedText() throws {
        for isOn in [true, false] {
            try assertIsTranslated(Toggle(isOn: .constant(isOn)) { EmptyView() }
                .toggleStyle(SquareShapedToggleStyle(withLabel: true)))
        }
    }

    // MARK: - Catalog
    func test_catalog_whenTextHasArguments_keepsThemInPortuguese() throws {
        let path = try XCTUnwrap(Bundle.module.path(forResource: "pt-BR", ofType: "lproj"))
        let portuguese = try XCTUnwrap(Bundle(path: path))

        func text(_ key: String, _ arguments: String...) -> String {
            String(format: portuguese.localizedString(forKey: key, value: nil, table: nil), arguments: arguments)
        }

        XCTAssertEqual(text("Checkbox %@", "Apple"), "Checkbox Apple")
        XCTAssertEqual(text("Radio button %@", "Apple"), "Botão tipo radio Apple")
        XCTAssertEqual(text("%@ tag with color %@", "Swift", "orange"), "Swift etiqueta com a cor orange")
    }
}

// MARK: - Helpers
private extension LocalizationTests {

    func assertIsTranslated(_ view: some View, file: StaticString = #filePath, line: UInt = #line) throws {
        let english = try render(view, language: "en")

        // Without this, a render that is never stable would look like a translation.
        XCTAssertEqual(english, try render(view, language: "en"), file: file, line: line)
        XCTAssertNotEqual(english, try render(view, language: "pt-BR"), file: file, line: line)
    }

    func render(_ view: some View, language: String) throws -> Data {
        let renderer = ImageRenderer(content: view
            .frame(width: 340, height: 220)
            .environment(\.locale, Locale(identifier: language)))
        return try XCTUnwrap(renderer.uiImage?.pngData())
    }
}
