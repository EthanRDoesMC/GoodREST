//
//  GoodRestDiagnostic.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/26/26.
//

import Foundation
import SwiftDiagnostics

enum GoodRestDiagnostic: String, DiagnosticMessage {
    case notAFunction
    case invalidPath

    var message: String {
        switch self {
        case .notAFunction:
            "Hey, that's not a function! GoodRest macros can only be used on functions."
        case .invalidPath:
            "The path here must be a string literal."
        }
    }

    var diagnosticID: MessageID {
        MessageID(domain: "GoodRest", id: rawValue)
    }

    var severity: DiagnosticSeverity {
        switch self {
        case .notAFunction, .invalidPath:
            return .error
        }
    }
}
