//
//  RealtimeSessionConnection.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The RTC connection parameters for a realtime session.
struct RealtimeSessionConnection: Equatable, Sendable {

    /// The server-assigned RTC room identifier.
    let roomID: String

    /// The local RTC user identifier.
    let userID: String

    /// The RTC room token.
    let token: String

    /// The remote user providing generated media.
    let botName: String?
}

/// The realtime session heartbeat failure callback.
typealias RealtimeSessionHeartbeatFailureHandler =
    @Sendable (
        _ sessionID: String,
        _ error: HuanjingError
    ) async -> Void
