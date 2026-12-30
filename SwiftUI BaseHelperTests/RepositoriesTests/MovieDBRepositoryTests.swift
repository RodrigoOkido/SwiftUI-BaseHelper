//
//  MovieDBRepositoryTests.swift
//  SwiftUI BaseHelperTests
//
//  Created by Rodrigo Okido on 12/03/24.
//

import Testing
@testable import SwiftUI_BaseHelper

@Suite("MovieDBRepositoryTests unit tests")
struct MovieDBRepositoryTests {

    @Test("Test: Initialize SUT should not call network")
    func testInitShouldNotCallNetwork() {
        let (network, _) = makeSUT()
        #expect(network.requestsCounter == 0)
    }

    @Test("Test: When calling getMovies() succeeds, should return movies list")
    func test_getMovies_WhenAPICallIsSuccessful_ShouldReturnMoviesList() async throws {

        let (network, repository) = makeSUT()
        network.mockedResponse = RemoteMovies(results: [TestMovieFactory.makeRemoteMovie(id: 870),
                                                        TestMovieFactory.makeRemoteMovie(id: 910)])

        let movies = try await repository.getMovies().get()

        #expect(movies.map(\.id) == [870, 910])
        #expect(network.requestsCounter == 1)
    }

    @Test("Test: When calling getMovies() fails, should return error with reason",
          arguments: [(404, RequestErrorType.notFound), (500, RequestErrorType.serverError)])
    func test_getMovies_WhenAPIFails_ShouldReturnErrorWithReason(statusCode: Int,
                                                                 errorType: RequestErrorType) async {

        let (network, repository) = makeSUT()
        network.mockedError = NetworkRequestError(statusCode: statusCode,
                                                  error: "Test failed successfully")

        let result = await repository.getMovies()
        switch result {
        case .success(_):
            Issue.record("Request should fail")
        case .failure(let error):
            #expect(error.errorType == errorType)
            #expect(error.errorMessage == "Test failed successfully")
            #expect(network.requestsCounter == 1)
        }
    }
}

// MARK: - Helper methods
extension MovieDBRepositoryTests {

    func makeSUT() -> (NetworkMock, MovieDBRepository) {
        let network = NetworkMock()
        return (network, MovieDBRepository(network: network))
    }
}
