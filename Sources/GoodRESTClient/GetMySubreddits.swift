//
//  GetMySubreddits.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/27/26.
//

import Foundation
import GoodREST

public struct GetMyTest: Endpoint<Test> {
    public let method: GoodREST.HTTPMethod = .get

    public let qualifier: String
    public let limit: Int
    public let after: String?

    public var path: String { "subreddits/mine/\(qualifier).json" }

    public var queryItems: [URLQueryItem] {
        URLQueryItem(name: "limit", value: String(limit))
        if let after { URLQueryItem(name: "after", value: after) }
    }
}
