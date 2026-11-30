//
//  GoodRESTClient.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation

/// A protocol that implements sending REST requests and automatically decoding the responses into an associated type.
///
/// `GoodRESTClient` is designed to be absurdly easy to get started with while remaining very customizable. To get started, all you need to do is define a struct, class or actor that conforms to GoodRESTClient, and give it a ``baseURL``.
public protocol GoodRESTClient: Sendable {
    /// The URL that the ``Endpoint/path`` of Endpoints are resolved relative to.
    var baseURL: URL { get }

    /// The URLSession used in all requests.
    var session: URLSession { get }

    /// Sends a REST request and returns its decoded body.
    ///
    /// `send` is the primary function with which you will interact with GoodREST.
    /// It takes a struct that conforms to ``Endpoint``, runs a network request, and, if successful, decodes the response as the struct's associated response type and returns it.
    ///
    /// If you have authentication, you should implement it here.
    /// Note that this function is designed to work well with extensions, so if you have a specific functionality you would like to add for a specific endpoint, you should consider doing so with an extension.
    /// - Note: By default, it simply runs ``perform(_:)``.
    /// - Parameters:
    ///   - endpoint: a struct conforming to ``Endpoint``.
    /// - Returns:
    ///   - The associated ``Endpoint/Response`` of `endpoint`.
    /// - Note: Calling `perform` rebuilds a URLRequest, so to retry the original request with any new parameters, simply call `perform` again.
    func send<E: Endpoint>(_ endpoint: E) async throws -> E.Response

    /// Provides a default behavior for decoding a response body into the associated response type.
    ///
    /// For most APIs you won't have to touch this function, but if your API generally returns something that is *not* standard JSON or you need special handling, you should implement this function in your conformance.
    /// - Parameters:
    ///   - body: The response body received from URLSession
    /// - Note: GoodREST has two ways to override how decoding is done: a default implementation (this) or `Endpoint`'s ``Endpoint/decode-8oikr``. The former should represent how API responses will need to be handled in most cases; the latter should be used in special cases.
    func decode<R: Decodable & Sendable>(_ body: Data) throws -> R

    var printDebug: Bool { get }
}

public extension GoodRESTClient {
    /// A 
    var client: Self { self }

    ///
    var session: URLSession { .shared }
    var printDebug: Bool { false }

    /// Performs a single request, without handling authentication or any of the such, to be used with `send`.
    ///
    /// In other words, it is 1:1 with actual requests, no authentication or anything like that. `perform` should contain exactly one call to a URLSession. In general, `perform` should not be used on its own outside of the context of conforming to ``GoodRESTClient`` (i.e. you can and should use it while implementing ``send(_:)-41bd8``, but not anywhere else).
    func perform<E: Endpoint>(_ endpoint: E) async throws -> E.Response {
        let request = try endpoint.buildRequest(baseURL: baseURL)
        if printDebug {
            print(request.url ?? "No url!")
            if let body = request.httpBody {
                print(String(data: body, encoding: .utf8) ?? "No body")
            }
        }
        let (data, response) = try await session.data(for: request)
        if printDebug {
            print(response, String(data: data, encoding: .utf8) ?? "No response body")
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.badResponse
        }
        guard endpoint.acceptedCodes.contains(httpResponse.statusCode) else {
            throw APIError.code(code: httpResponse.statusCode)
        }

        if let ignored = IgnoredResponse() as? E.Response { return ignored }
        return try (endpoint.decode ?? decode)(data)
    }

    /// Calls `perform` and returns its value.
    func send<E: Endpoint>(_ endpoint: E) async throws -> E.Response {
        try await perform(endpoint)
    }

    /// Sends a REST request without returning a value.
    ///
    /// This `send` is a different function from ``send(_:)-1mrzr``. It simply calls *that* `send` without returning its implicit value of ``IgnoredResponse``.
    /// - Parameters:
    ///   - endpoint: a struct conforming to ``Endpoint``.
    func send<E: Endpoint>(_ endpoint: E) async throws where E.Response == IgnoredResponse {
        _ = try await perform(endpoint) as IgnoredResponse
    }

    /// Decodes the response into the Endpoint's Response type using JSONDecoder.
    func decode<R: Decodable & Sendable>(_ body: Data) throws -> R {
        try JSONDecoder().decode(R.self, from: body)
    }
}
