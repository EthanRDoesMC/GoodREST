//
//  EndpointSpec 2.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation
import SwiftCompilerPlugin
import SwiftDiagnostics
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

struct EndpointSpec {
    let typeName: String
    let path: String
    let method: String
    let returnType: String

    init?(
        node: AttributeSyntax,
        declaration: some DeclSyntaxProtocol,
        context: some MacroExpansionContext
    ) {
        guard let fn = declaration.as(FunctionDeclSyntax.self) else {
            context.diagnose(Diagnostic(
                node: Syntax(declaration),
                message: GoodRestDiagnostic.notAFunction
            ))
            return nil
        }

        guard case let .argumentList(args)? = node.arguments,
              let literal = args.first?.expression.as(StringLiteralExprSyntax.self),
              let path = literal.segments.first?.as(StringSegmentSyntax.self)?.content.text
                else {
            context.diagnose(Diagnostic(
                node: Syntax(node),
                message: GoodRestDiagnostic.invalidPath
            ))
            return nil
        }

        let name = fn.name.text
        self.typeName = name.prefix(1).uppercased() + name.dropFirst()
        self.path = path
        self.method = "." + node.attributeName.trimmedDescription.lowercased()
        self.returnType = if let type = fn.signature.returnClause?.type.trimmedDescription {
            "<\(type)>"
        } else { "" }
    }
}
