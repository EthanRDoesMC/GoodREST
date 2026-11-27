//
//  MacroError.swift
//  GoodREST
//
//  Created by Ethan Chaffin on 11/27/26.
//

import Foundation

struct MacroError: Error, CustomStringConvertible {
    let description: String
    init(_ description: String) { self.description = description }
}
