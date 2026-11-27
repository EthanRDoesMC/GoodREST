//
//  JsonEntry.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

public struct JsonEntry: Sendable, Equatable {
    public var key: String
    public var value: JsonValue
}
