//
//  RealtimeConfiguration.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Business configuration for creating a realtime manager.
public struct RealtimeConfiguration: Equatable, Sendable {

    /// The model used for realtime generation.
    public let model: RealtimeModel

    /// Whether interpolation of generated remote video is enabled by default.
    public let isFrameInterpolationEnabled: Bool

    /// Whether uplink and downlink quality levels adapt automatically.
    ///
    /// When disabled, each connection starts at L1. Manual changes remain available.
    public let isAdaptiveQualityEnabled: Bool

    /// Creates realtime business configuration.
    public init(
        model: RealtimeModel,
        isFrameInterpolationEnabled: Bool = true,
        isAdaptiveQualityEnabled: Bool = true
    ) {
        self.model = model
        self.isFrameInterpolationEnabled = isFrameInterpolationEnabled
        self.isAdaptiveQualityEnabled = isAdaptiveQualityEnabled
    }
}
