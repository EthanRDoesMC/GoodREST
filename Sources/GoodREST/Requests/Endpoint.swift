//
//  Endpoint.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 6/29/26.
//

import Foundation

/// A protocol to represent a REST endpoint.
///
/// 
public protocol Endpoint<Response>: Sendable {
    associatedtype Response: Decodable & Sendable = IgnoredResponse

    var path: String { get }
    var method: HTTPMethod { get }
    var acceptedCodes: Set<Int> { get }

    var headers: [String: String]? { get }
    var queryItems: [URLQueryItem]? { get }
    var body: RequestBody { get }

    var decode: (@Sendable (_ data: Data) throws -> Response)? { get }
    func buildRequest(baseURL: URL?) throws -> URLRequest
}

public extension Endpoint {
    var acceptedCodes: Set<Int> { Set<Int>(200..<300) }
    var headers: [String: String]? { nil }
    var queryItems: [URLQueryItem]? { nil }
    var body: RequestBody { .none }
    var decode: (@Sendable (_ data: Data) throws -> Response)? { nil }
}

