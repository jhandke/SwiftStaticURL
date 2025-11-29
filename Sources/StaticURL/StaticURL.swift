import Foundation

/// A macro that produces a checked Foundation.URL object. For example,
///
///         #staticURL("https://example.com")
///
@freestanding(expression)
public macro staticURL(_ value: StaticString) -> URL = #externalMacro(module: "StaticURLMacros", type: "StaticURLMacro")
