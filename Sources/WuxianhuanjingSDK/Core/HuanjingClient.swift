//
//  HuanjingClient.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Unified SDK entry point for realtime generation, storage, media services, and account credit queries.
public final class HuanjingClient: Sendable {

    /// The client's global configuration.
    public let configuration: HuanjingConfiguration

    /// The service used for storage credentials, media safety checks, and account credit queries.
    private let apiService: any ApiServicing

    /// Creates an SDK client.
    ///
    /// - Parameter configuration: Global SDK configuration.
    public init(
        configuration: HuanjingConfiguration
    ) {
        self.configuration = configuration
        HuanjingLogger.configure(
            options: configuration.loggerOptions,
            environment: configuration.environment
        )
        apiService = ApiService(
            apiKey: configuration.apiKey,
            baseURL: configuration.environment.apiBaseURL
        )
    }

    /// Creates an SDK client with the specified API service.
    ///
    /// - Parameters:
    ///   - configuration: The client configuration, which also sets global log options and language.
    ///   - apiService: The service used for storage and account credit queries.
    init(
        configuration: HuanjingConfiguration,
        apiService: any ApiServicing
    ) {
        self.configuration = configuration
        HuanjingLogger.configure(
            options: configuration.loggerOptions,
            environment: configuration.environment
        )
        self.apiService = apiService
    }

    /// Creates a component managing local media, realtime connections, and generation tasks.
    ///
    /// Component creation and local preview do not validate the API key; server access validates credentials.
    /// Realtime requests use the client's environment independently of the selected model.
    ///
    /// - Parameter options: Business configuration including the realtime generation model.
    ///
    /// - Returns: The component managing local camera or external media and realtime generation.
    @MainActor
    public func createRealtimeManager(
        options: RealtimeConfiguration
    ) -> any HuanjingRealtimeManaging {
        HuanjingRealtimeManager(
            options: options,
            apiService: ApiService(
                apiKey: configuration.apiKey,
                baseURL: configuration.environment.realtimeApiBaseURL
            )
        )
    }

    /// Creates a file storage manager.
    ///
    /// - Returns: The storage manager for uploading and downloading media files.
    ///
    /// - Throws: `HuanjingError` if the global SDK configuration is invalid.
    public func createStorageManager() throws -> any HuanjingStorageManaging {
        try configuration.validate()
        return HuanjingStorageManager(apiService: apiService)
    }

    /// Fetches the remaining credits for the account owning this client's API key.
    ///
    /// Each call requests the current server balance using the client's general service environment.
    /// Your app controls when to refresh the balance and how to handle insufficient credits.
    ///
    /// - Returns: The server-reported balance, in credits, including fractional credits.
    ///
    /// - Throws: `HuanjingError` on invalid credentials, request failure, an invalid response, or cancellation.
    public func getCreditBalance() async throws -> HuanjingCreditBalance {
        try configuration.validate()
        return try await apiService.get(
            "/balance",
            as: HuanjingCreditBalance.self
        )
    }

    /// Creates a media processing and capability query service.
    ///
    /// - Parameter model: The model defining media input rules; defaults to `1.1`.
    ///
    /// - Returns: The service calculating model input dimensions and querying platform media capabilities.
    public func createMediaService(
        model: RealtimeModel = .standard
    ) -> any MediaServicing {
        MediaService(model: model)
    }
}
