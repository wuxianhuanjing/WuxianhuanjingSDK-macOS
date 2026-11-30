//
//  HuanjingConfiguration.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Global SDK configuration.
public struct HuanjingConfiguration: Equatable, Sendable {

    /// The API key used to call Huanjing services.
    public let apiKey: String

    /// The service environment, which also selects log detail language: Chinese domestically, English overseas.
    /// Log language is global and follows the most recently created client.
    public let environment: HuanjingEnvironment

    /// The enabled SDK log types; logging is disabled by default.
    public let loggerOptions: HuanjingLoggerOption

    /// Creates global SDK configuration.
    ///
    /// - Parameters:
    ///   - apiKey: The API key used to call Huanjing services.
    ///   - environment: The SDK service environment; defaults to the domestic environment.
    ///   - loggerOptions: The SDK log types to enable; empty by default.
    public init(
        apiKey: String,
        environment: HuanjingEnvironment = .china,
        loggerOptions: HuanjingLoggerOption = []
    ) {
        let resolvedApiKey = apiKey.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        self.apiKey = resolvedApiKey
        self.environment = environment
        self.loggerOptions = loggerOptions
    }

    /// Checks that the API key is nonempty before server requests.
    ///
    /// - Throws: `HuanjingError` if the API key is empty.
    public func validate() throws {
        guard !apiKey.isEmpty else {
            throw HuanjingError(
                code: .invalidAPIKey,
                message: "API key cannot be empty"
            )
        }
    }
}
