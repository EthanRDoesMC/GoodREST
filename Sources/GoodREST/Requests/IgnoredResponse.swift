//
//  IgnoredResponse.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/27/26.
//

import Foundation

/// A stand-in for "No response should be expected for this Endpoint".
///
/// If the client receives an accepted code, then it will check if the Endpoint Response is IgnoredResponse. If it is, no attempt will be made to decode the body.
///
/// There is an extension on GoodRESTClient when Response is IgnoredResponse that does not return a value, so you don't have to write `_ = try await client.send(...)` and can just call the function.
public struct IgnoredResponse: Decodable, Sendable {
    internal init() {}
    public init(from decoder: Decoder) throws {}
}
