import XCTest
import SwiftUI
@testable import DesignSystem

final class DesignSystemTests: XCTestCase {
    func testExample() throws {
        // XCTest Documentation
        // https://developer.apple.com/documentation/xctest

        // Defining Test Cases and Test Methods
        // https://developer.apple.com/documentation/xctest/defining_test_cases_and_test_methods
    }

    @MainActor
    func test_messageBubbleView_bothAlignments_buildsWithoutCrashing() throws {
        let leading = MessageBubbleView(text: "Received", backgroundColor: .backgroundGray, alignment: .leading)
        let trailing = MessageBubbleView(text: "Sent", backgroundColor: .backgroundBlue, alignment: .trailing)

        XCTAssertNotNil(leading.body)
        XCTAssertNotNil(trailing.body)
    }

    @MainActor
    func test_progressBarView_whenParentChangesProgress_rendersNewValue() throws {
        func progressBar(_ progress: CGFloat) -> some View {
            ProgressBarView(progress: progress, style: .circular)
                .frame(width: 100, height: 100)
        }

        // The same renderer keeps the view identity, as a parent updating its child does.
        let renderer = ImageRenderer(content: progressBar(0.1))
        let initial = try XCTUnwrap(renderer.uiImage?.pngData())
        XCTAssertEqual(initial, try XCTUnwrap(renderer.uiImage?.pngData()))

        renderer.content = progressBar(0.8)
        XCTAssertNotEqual(initial, try XCTUnwrap(renderer.uiImage?.pngData()))
    }
}
