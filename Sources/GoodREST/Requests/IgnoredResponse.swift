//
//  IgnoredResponse.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/27/26.
//

import Foundation

public struct IgnoredResponse: Decodable, Sendable {
    internal init() {}
    public init(from decoder: Decoder) throws {}
}
