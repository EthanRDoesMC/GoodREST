//
//  DynamicKey.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation

internal struct DynamicKey: CodingKey {
    var stringValue: String
    var intValue: Int? { nil }
    init(_ stringValue: String) { self.stringValue = stringValue }
    init?(stringValue: String) { self.stringValue = stringValue }
    init?(intValue: Int) { nil }
}
