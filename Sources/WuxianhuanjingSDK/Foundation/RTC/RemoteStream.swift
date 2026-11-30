//
//  RemoteStream.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Identifies a remote primary stream in an RTC room.
struct RemoteStream: Equatable, Hashable, Sendable {

    /// The stream's RTC room identifier.
    let roomID: String

    /// The stream owner's RTC user identifier.
    let userID: String
}
