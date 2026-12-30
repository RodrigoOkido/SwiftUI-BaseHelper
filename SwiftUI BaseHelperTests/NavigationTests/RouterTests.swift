//
//  RouterTests.swift
//  SwiftUI BaseHelperTests
//
//  Created by Rodrigo Okido on 29/12/26.
//

import Testing
@testable import SwiftUI_BaseHelper

@Suite("Router unit tests")
struct RouterTests {

    @Test("pop() with an empty path does nothing")
    func test_pop_WhenPathIsEmpty_ShouldNotCrash() {
        let router = Router<DestinationView>()
        router.pop()
        #expect(router.path.isEmpty)

        router.present(view: .sheetView)
        router.pop()
        #expect(router.bottomSheetPath.isEmpty)
    }

    @Test("navigate() then pop() returns to the root")
    func test_pop_WhenPathHasOneView_ShouldRemoveIt() {
        let router = Router<DestinationView>()
        router.navigate(to: DestinationView.cardsView)
        #expect(router.path.count == 1)
        router.pop()
        #expect(router.path.isEmpty)
    }

    @Test("A new presentation always starts at its root view")
    func test_present_WhenPreviousSheetHadPath_ShouldStartWithEmptyPath() {
        let router = Router<DestinationView>()
        router.present(view: .sheetView)
        router.navigate(to: DestinationView.cardsView)
        #expect(router.bottomSheetPath.count == 1)
        router.dismiss()

        router.present(view: .sheetView)
        #expect(router.bottomSheetPath.isEmpty)

        router.navigate(to: DestinationView.cardsView)
        router.dismiss()
        router.presentFullScreen(view: .sheetView)
        #expect(router.bottomSheetPath.isEmpty)

        router.navigate(to: DestinationView.cardsView)
        router.dismiss()
        router.presentWithDynamicHeight(view: .dynamicSheetView)
        #expect(router.bottomSheetPath.isEmpty)
    }
}
