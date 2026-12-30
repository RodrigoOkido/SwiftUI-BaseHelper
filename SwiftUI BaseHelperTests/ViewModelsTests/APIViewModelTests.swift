//
//  APIViewModelTests.swift
//  SwiftUI BaseHelperTests
//
//  Created by Rodrigo Okido on 29/12/26.
//

import Testing
@testable import SwiftUI_BaseHelper

@Suite("APIViewModel unit tests")
struct APIViewModelTests {

    @Test("Movies already loaded are not requested again")
    func test_requestPopularMoviesIfNeeded_WhenAlreadyLoaded_ShouldNotRequestAgain() async {
        let repository = MockMovieDBRepository(network: NetworkMock())
        let viewModel = APIViewModel(movieDBService: repository)

        await viewModel.requestPopularMoviesIfNeeded()
        await viewModel.requestPopularMoviesIfNeeded()

        #expect(viewModel.popularMovies.map(\.id) == [870, 910])
        #expect(repository.calledMethods == [.getMovies])
    }

    @Test("Refreshing always requests again")
    func test_requestPopularMovies_WhenAlreadyLoaded_ShouldRequestAgain() async {
        let repository = MockMovieDBRepository(network: NetworkMock())
        let viewModel = APIViewModel(movieDBService: repository)

        await viewModel.requestPopularMoviesIfNeeded()
        await viewModel.requestPopularMovies()

        #expect(repository.calledMethods == [.getMovies, .getMovies])
    }

    // The old movies are still in memory after a failed refresh, but the screen shows the
    // error. Returning to it must request again, otherwise the user gets stuck there.
    @Test("Returning to the screen after a failed refresh requests again")
    func test_requestPopularMoviesIfNeeded_WhenRefreshFailed_ShouldRequestAgain() async {
        let repository = MockMovieDBRepository(network: NetworkMock())
        let viewModel = APIViewModel(movieDBService: repository)

        await viewModel.requestPopularMoviesIfNeeded()
        repository.requestShouldFail = true
        await viewModel.requestPopularMovies()
        guard case .error = viewModel.viewState else {
            Issue.record("Should be on error state")
            return
        }

        repository.requestShouldFail = false
        await viewModel.requestPopularMoviesIfNeeded()

        #expect(repository.calledMethods.count == 3)
        guard case .loaded = viewModel.viewState else {
            Issue.record("Should be loaded after returning to the screen")
            return
        }
    }

    @Test("A failure shows the error and a retry recovers from it")
    func test_requestPopularMovies_WhenFailsAndRetries_ShouldLoad() async {
        let repository = MockMovieDBRepository(network: NetworkMock())
        repository.requestShouldFail = true
        let viewModel = APIViewModel(movieDBService: repository)

        await viewModel.requestPopularMovies()
        guard case .error(let error) = viewModel.viewState else {
            Issue.record("Should be on error state")
            return
        }
        #expect(viewModel.getRequestErrorMessage(from: error) == "Test failed successfully")

        repository.requestShouldFail = false
        await viewModel.requestPopularMovies()
        guard case .loaded = viewModel.viewState else {
            Issue.record("Should be loaded after retrying")
            return
        }
    }
}
