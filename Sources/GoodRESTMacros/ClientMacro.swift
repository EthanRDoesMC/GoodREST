//
//  ClientMacro.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/27/26.
//


import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxMacros

public struct ClientMacro: MemberMacro {
    public static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        guard case let .argumentList(arguments)? = node.arguments,
              let argument = arguments.first?.expression,
              let typeAccess = argument.as(MemberAccessExprSyntax.self),
              typeAccess.declName.baseName.text == "self",
              let base = typeAccess.base
                else {
            throw MacroError("@Client needs a GoodRESTClient!")
        }

        let typeName = base.trimmedDescription

        return [
            "let client = \(raw: typeName)()"
        ]
    }
}
