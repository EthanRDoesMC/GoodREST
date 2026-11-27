//
//  EndpointMacro.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct EndpointMacro: PeerMacro, BodyMacro {

    public static func expansion(
        of node: AttributeSyntax,
        providingPeersOf declaration: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext
    ) -> [DeclSyntax] {
        guard let spec = EndpointSpec(node: node, declaration: declaration, context: context) else {
            return []
        }
        return [
            """
            struct \(raw: spec.typeName): Endpoint\(raw: spec.returnType) {
                let path: String = \(literal: spec.path)
                let method: HTTPMethod = \(raw: spec.method)
            }
            """
        ]
    }

    public static func expansion(
        of node: AttributeSyntax,
        providingBodyFor declaration: some DeclSyntaxProtocol & WithOptionalCodeBlockSyntax,
        in context: some MacroExpansionContext
    ) throws -> [CodeBlockItemSyntax] {
        guard let spec = EndpointSpec(node: node, declaration: declaration, context: context) else {
            return []
        }
        return [
            "return try await client.send(\(raw: spec.typeName)())"
        ]
    }
}
