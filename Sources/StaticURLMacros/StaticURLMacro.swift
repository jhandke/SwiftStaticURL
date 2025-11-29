//
//  StaticURLMacro.swift
//  StaticURL
//
//  Created by Jakob Handke on 29.11.25.
//

import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import Foundation

/// Implementation of the `staticURL` macro, which takes a string literal
/// and produces a Foundation.URL object while checking the validity
/// of the given string. For example
///
///     #staticURL("https://example.com")
///
///  will expand to
///
///     Foundation.URL(string: "https://example.com")!
public struct StaticURLMacro: ExpressionMacro {
    public static func expansion(
        of node: some FreestandingMacroExpansionSyntax,
        in context: some MacroExpansionContext
    ) throws(StaticURLMacroError) -> ExprSyntax {
        guard let argument = node.arguments.first?.expression,
              let literal = argument.as(StringLiteralExprSyntax.self),
              case .stringSegment(let segment) = literal.segments.first
        else {
            throw .noStringProvided
        }


        guard URL(string: segment.content.text) != nil else {
            throw .noValidURL
        }

        return "Foundation.URL(string: \(argument))!"
    }
}

@main
struct StaticURLPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        StaticURLMacro.self
    ]
}
