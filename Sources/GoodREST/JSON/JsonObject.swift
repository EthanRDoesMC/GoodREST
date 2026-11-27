//
//  JsonObject.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/19/26.
//

public struct JsonObject: Sendable, Equatable, Codable {
    public var entries: [JsonEntry]

    public init(_ entries: [JsonEntry]) { self.entries = entries }

    public subscript(key: String) -> JsonValue? { entries.first { $0.key == key }?.value }

    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: DynamicKey.self)
        entries = try c.allKeys.map {
            JsonEntry(key: $0.stringValue, value: try c.decode(JsonValue.self, forKey: $0))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: DynamicKey.self)
        for entry in entries {
            try c.encode(entry.value, forKey: DynamicKey(entry.key))
        }
    }
}
