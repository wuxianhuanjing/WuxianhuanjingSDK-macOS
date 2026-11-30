//
//  RoomJoinConfiguration.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// RTC room join parameters.
struct RoomJoinConfiguration: Equatable, Sendable {

    /// The RTC room identifier to join.
    let roomID: String

    /// The local RTC user identifier.
    let userID: String

    /// The room authentication token.
    let token: String
}
