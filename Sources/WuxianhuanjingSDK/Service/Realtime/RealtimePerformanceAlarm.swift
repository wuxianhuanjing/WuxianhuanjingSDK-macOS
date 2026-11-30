//
//  RealtimePerformanceAlarm.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Realtime performance limitation state.
public enum RealtimePerformanceStatus: String, CaseIterable, Sendable {

    /// Device performance is limited; callers should consider the suggested video format.
    case limited = "Limited"

    /// Device performance has recovered.
    case recovered = "Recovered"
}

/// Realtime performance alarm information.
public struct RealtimePerformanceAlarm: Equatable, Sendable {

    /// Whether device performance is limited or recovered.
    public let status: RealtimePerformanceStatus

    /// The RTC-recommended fallback format; nil for invalid recommendations.
    public let suggestedVideoFormat: RealtimeVideoFormat?

    /// Creates realtime performance alarm information.
    public init(
        status: RealtimePerformanceStatus,
        suggestedVideoFormat: RealtimeVideoFormat?
    ) {
        self.status = status
        self.suggestedVideoFormat = suggestedVideoFormat
    }
}

/// The realtime performance alarm listener.
public typealias RealtimePerformanceAlarmListener =
    @MainActor @Sendable (
        RealtimePerformanceAlarm
    ) -> Void
