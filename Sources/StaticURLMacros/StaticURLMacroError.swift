//
//  StaticURLMacroError.swift
//  StaticURL
//
//  Created by Jakob Handke on 29.11.25.
//

import Foundation

public enum StaticURLMacroError: String, Error, CustomStringConvertible {
    case noStringProvided = "Argument is missing or not a String literal"
    case noValidURL = "Argument is not a valid URL"

    public var description: String { rawValue }
}
