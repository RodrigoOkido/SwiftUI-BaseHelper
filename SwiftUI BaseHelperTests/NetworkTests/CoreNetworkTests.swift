//
//  CoreNetworkTests.swift
//  SwiftUI BaseHelperTests
//
//  Created by Rodrigo Okido on 30/12/26.
//

import Foundation
import Testing
@testable import SwiftUI_BaseHelper

@Suite("CoreNetwork unit tests")
struct CoreNetworkTests {

    private let network: CoreNetwork

    init() {
        // CoreNetwork resolves these from the DependencyFactory. The environment is replaced
        // so the tests depend on no real API.
        CoreModuleDependencies().setupDependencies()
        DependencyFactory.shared.register(StubEnvironment(), as: EnvironmentProtocol.self)

        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StatusCodeURLProtocol.self]
        network = CoreNetwork(session: URLSession(configuration: configuration))
    }

    @Test("A failed request describes the status code, not the server message", arguments: [401, 500])
    func test_request_WhenStatusCodeIsAnError_ShouldReturnGenericMessage(statusCode: Int) async {
        let response = await network.request(endpoint: StatusCodeEndpoint(statusCode: statusCode),
                                             method: .GET,
                                             interceptors: [],
                                             responseType: StubModel.self,
                                             errorType: NetworkRequestError.self)

        guard case .failure(let error) = response else {
            Issue.record("Request should fail")
            return
        }
        #expect(error.statusCode == statusCode)
        #expect(error.error == HTTPURLResponse.localizedString(forStatusCode: statusCode))
        #expect(error.isTokenError == (statusCode == 401))
    }

    @Test("A failed request without a response model has the same generic message", arguments: [401, 500])
    func test_requestWithoutModel_WhenStatusCodeIsAnError_ShouldReturnGenericMessage(statusCode: Int) async {
        let response = await network.request(endpoint: StatusCodeEndpoint(statusCode: statusCode),
                                             method: .GET,
                                             interceptors: [],
                                             errorType: NetworkRequestError.self)

        guard case .failure(let error) = response else {
            Issue.record("Request should fail")
            return
        }
        #expect(error.statusCode == statusCode)
        #expect(error.error == HTTPURLResponse.localizedString(forStatusCode: statusCode))
        #expect(error.isTokenError == (statusCode == 401))
    }

    @Test("A successful response that can't be decoded says so")
    func test_request_WhenBodyIsNotTheExpectedModel_ShouldReturnDecodingMessage() async {
        let response = await network.request(endpoint: StatusCodeEndpoint(statusCode: 200),
                                             method: .GET,
                                             interceptors: [],
                                             responseType: StubModel.self,
                                             errorType: NetworkRequestError.self)

        guard case .failure(let error) = response else {
            Issue.record("Request should fail")
            return
        }
        #expect(error.statusCode == 200)
        #expect(error.error == "Could not read the server response")
    }
}

// MARK: - Mocks
private struct StubModel: Codable {

    let id: Int
}

private final class StubEnvironment: EnvironmentProtocol {

    let infoDictionary: [String: Any] = [:]
    let baseURL = "https://example.com"
    let apiKey = ""
    let publicKey = ""
    let privateKey = ""

    func getValue(forKey key: String) -> String { "" }
}

private struct StatusCodeEndpoint: Endpoint {

    let statusCode: Int
    var path: String { "/\(statusCode)" }
}

/// Answers with the status code present in the URL path, so parallel tests share no state.
/// The body is valid JSON, but never a valid `StubModel`.
nonisolated private final class StatusCodeURLProtocol: URLProtocol {

    override class func canInit(with request: URLRequest) -> Bool { true }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        guard let url = request.url,
              let statusCode = Int(url.lastPathComponent),
              let response = HTTPURLResponse(url: url,
                                             statusCode: statusCode,
                                             httpVersion: nil,
                                             headerFields: nil) else {
            client?.urlProtocol(self, didFailWithError: URLError(.badURL))
            return
        }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(#"{"message": "Message from the server"}"#.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}
