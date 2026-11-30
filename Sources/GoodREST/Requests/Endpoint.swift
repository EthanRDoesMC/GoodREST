//
//  Endpoint.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 6/29/26.
//

import Foundation

/// A protocol to represent a REST endpoint.
///
/// Endpoint's primary idea is to have an easy-to-maintain, easy-to-test abstraction over the *setup* of a REST call. It keeps the details of what *every* call of this type needs away from the details of what *this* call needs.
///
/// Endpoint is designed to be flexible with whatever systems you're comfortable with. The developer of this package is personally a big fan of MetaCodable, and so while GoodREST does not depend on it, I can assure you it works well with it. GoodREST is not trying to replace your data model, so it should work well with most architectures.
///
///
///
/// An Endpoint can be thought of in a declarative sense:
/// - Where is it (``path``),
/// - what kind of request is it (``method``),
/// - what codes are acceptable (``acceptedCodes``),
/// - what does it return (``Response``),
/// - what does it need (``headers-2dwcv``, ``queryItems-1zpao``, and ``body-8oarx``),
///
/// and furthermore, on rare occasions:
/// - how does it decode the body into its response (``decode-6ey18``),
/// - and how does it build the URLRequest (``buildRequest(baseURL:)-9pogv``).
///
/// An Endpoint only requires two things to be usable: a ``path`` and a ``method``.
/// It can be constructed like so:
/// ```swift
/// struct PostTest: Endpoint {
///   let path: String = "test"
///   let method: HTTPMethod = .post
/// }
/// ```
///
/// To return a Decodable struct, simply specify it as the generic type for Endpoint:
/// ```swift
/// struct Test: Codable {
///     let name: String
/// }
/// struct GetTest: Endpoint<Test> {
///     let path: String = "test"
///     let method: HTTPMethod = .get
/// }
/// ```
///
/// To send a request body struct, set up a value for ``body-8oarx``. It helps to have the body (or its parameters) as a variable on your Endpoint without a default value, so that the initializer automatically has the values you need, like so:
/// ```swift
/// struct Lookup: Codable {
///     let id: Int
/// }
/// struct GetSpecificTest: Endpoint<Test> {
///     let path: String = "test"
///     let method: HTTPMethod = .get
///     let id: Int
///     var body: RequestBody {
///         .jsonStruct(Lookup(id: id))
///     }
/// }
/// ```
///
/// To call an Endpoint, you need an instance of a struct, class, or actor that conforms to ``GoodRESTClient``. Then call ``GoodRESTClient-protocol/send(_:)``:
/// ```swift
/// actor YourClient: GoodRESTClient {
///     let baseURL = URL(string: "https://example.com/")!
/// }
/// let client = YourClient()
/// let result: Test = try await client.send(GetSpecificTest(id: 1))
/// // if you have an Endpoint whose Response type is IgnoredResponse, you can just say:
/// try await client.send(PostTest())
/// ```
public protocol Endpoint<Response>: Sendable {
    /// The type of the value that will ultimately be returned from calling ``GoodRESTClient-protocol/send(_:)`` on this Endpoint.
    associatedtype Response: Decodable & Sendable = IgnoredResponse

    /// The path, relative to the base URL, at which this Endpoint is located.
    ///
    /// - Note: path does not have to be `let`. It can be a computed property. That means it can be dynamic.
    /// - Note: path can include a base URL of its own to override the default; just make sure it starts with `https://` or the like.
    var path: String { get }

    /// The HTTP method that will be used with this request, such as GET or POST.
    var method: HTTPMethod { get }

    /// The HTTP response codes that will be considered "Success".
    ///
    /// By default, this is `200..<300`.
    var acceptedCodes: Set<Int> { get }

    /// Headers that will be set in the request for this Endpoint, in key-value pairs.
    var headers: [String: String] { get }

    /// The items that will be used as query components in the URL.
    ///
    /// A QueryItemBuilder is attached to this property, which means you can write it like so:
    /// ```swift
    /// var queryItems: [URLQueryItem] {
    ///     URLQueryItem(name: "name", value: "value")
    ///     if let id {
    ///         URLQueryItem(name: "id", value: id)
    ///     }
    /// }
    /// ```
    @QueryItemBuilder var queryItems: [URLQueryItem] { get }

    /// The body that will be sent in the request.
    var body: RequestBody { get }

    /// Specifies a unique decoding behavior for this Endpoint.
    ///
    /// This is nil by default; when decode is nil, GoodRESTClient will use *its* ``GoodRESTClient/decode(_:)-4nct4`` instead.
    /// - Parameters:
    ///   - data: The data received in the response, assuming it was successful
    var decode: (@Sendable (_ data: Data) throws -> Response)? { get }

    /// Constructs a URLRequest from the parameters of Endpoint.
    ///
    /// In most cases you can use the default implementation of this function.
    /// If you need to make alterations, just copy the original implementation and change it as you need.
    func buildRequest(baseURL: URL?) throws -> URLRequest
}

public extension Endpoint {
    var acceptedCodes: Set<Int> { Set<Int>(200..<300) }
    var headers: [String: String] { [:] }
    var queryItems: [URLQueryItem] { [] }
    var body: RequestBody { .none }
    var decode: (@Sendable (_ data: Data) throws -> Response)? { nil }
}

public typealias QueryItemBuilder = CollectionBuilder<URLQueryItem>
