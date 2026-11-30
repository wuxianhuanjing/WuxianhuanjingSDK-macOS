//
//  StreamID.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Internal SDK identifiers for local and remote media streams.
enum StreamID: String, Sendable {

    /// The local input stream identifier.
    case local = "stream-local"

    /// The remote result stream identifier.
    case remote = "stream-remote"
}
