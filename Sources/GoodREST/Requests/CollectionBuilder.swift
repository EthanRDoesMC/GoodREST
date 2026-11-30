//
//  CollectionBuilder.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/27/26.
//

import Foundation

@resultBuilder
public struct CollectionBuilder<Element>: Sendable {
    public static func buildBlock(_ components: [Element]...) -> [Element] {
        components.flatMap { $0 }
    }

    public static func buildExpression(_ expression: Element) -> [Element] {
        [expression]
    }

    public static func buildExpression(_ expression: [Element]) -> [Element] {
        expression
    }

    public static func buildExpression(_ expression: Element?) -> [Element] {
        expression.map { [$0] } ?? []
    }

    public static func buildOptional(_ components: [Element]?) -> [Element] {
        components ?? []
    }

    public static func buildEither(first components: [Element]) -> [Element] {
        components
    }

    public static func buildEither(second components: [Element]) -> [Element] {
        components
    }

    public static func buildArray(_ components: [[Element]]) -> [Element] {
        components.flatMap { $0 }
    }
}
