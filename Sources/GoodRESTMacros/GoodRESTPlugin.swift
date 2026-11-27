//
//  GoodRESTPlugin.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

@main
struct GoodRESTPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        EndpointMacro.self,
        ClientMacro.self
    ]
}
