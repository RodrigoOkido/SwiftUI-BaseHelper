//
//  NetworkMock.swift
//  SwiftUI BaseHelperTests
//
//  Created by Rodrigo Okido on 13/03/24.
//

import Foundation
@testable import SwiftUI_BaseHelper

final class NetworkMock: CoreNetworkProtocol {

    var requestsCounter: Int

    /// What the network answers. Set one of them before making a request.
    var mockedResponse: (any Codable)?
    var mockedError: NetworkRequestError?

    init(requestsCounter: Int = 0) {
        self.requestsCounter = requestsCounter
    }

    func request<T, Parameters, E>(endpoint: Endpoint,
                                   method: HTTPVerb,
                                   interceptors: [RequestInterceptor],
                                   parameters: Parameters,
                                   responseType: T.Type,
                                   errorType: E.Type) async -> RequestResponse<T, E> where T : Codable, Parameters : Encodable, E : Codable, E : Error {

        requestsCounter += 1
        return mockResult(response: mockedResponse as? T,
                          error: mockedError as? E)
    }
    
    func request<Parameters, E>(endpoint: Endpoint,
                                method: HTTPVerb,
                                interceptors: [RequestInterceptor],
                                parameters: Parameters,
                                errorType: E.Type) async -> RequestEmptyResponse<E> where Parameters : Encodable, E : Codable, E : Error {
       
        requestsCounter += 1
        return mockEmptyResult(error: mockedError as? E)
    }
    
    func request<T, E>(endpoint: Endpoint,
                       method: HTTPVerb,
                       interceptors: [RequestInterceptor],
                       responseType: T.Type,
                       errorType: E.Type) async -> RequestResponse<T, E> where T : Codable, E : Codable, E : Error {

        requestsCounter += 1
        return mockResult(response: mockedResponse as? T,
                          error: mockedError as? E)
    }
    
    func request<E>(endpoint: Endpoint,
                    method: HTTPVerb,
                    interceptors: [RequestInterceptor],
                    errorType: E.Type) async -> RequestEmptyResponse<E> where E : Codable, E : Error {

        requestsCounter += 1
        return mockEmptyResult(error: mockedError as? E)
    }
}

// MARK: - Result Mocks
extension NetworkMock {

    func mockResult<T, E>(response: T?,
                          error: E?) -> RequestResponse<T, E> where T : Codable, E : Codable, E : Error {

        if let response = response {
            return .success(response)
        } else if let error = error {
            return .failure(error as! NetworkRequestError)
        } else {
            fatalError("Both response and error are nil.")
        }
    }

    func mockEmptyResult<E>(error: E?) -> RequestEmptyResponse<E> where E : Codable, E : Error {

        if let error = error {
            return .failure(error as! NetworkRequestError)
        } else {
            return .success
        }
    }
}
