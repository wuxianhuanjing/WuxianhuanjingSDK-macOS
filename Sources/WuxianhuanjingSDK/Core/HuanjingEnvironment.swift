//
//  HuanjingEnvironment.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// The Huanjing service environment.
public enum HuanjingEnvironment: String, CaseIterable, Equatable, Sendable {

    /// The domestic environment.
    case china

    /// The overseas environment.
    case global
}

extension HuanjingEnvironment {

    /// The general API URL for this environment.
    var apiBaseURL: URL {
        switch self {
        case .china:
            HuanjingEndpoint.apiBaseURL
        case .global:
            HuanjingEndpoint.apiBaseURL
        }
    }

    /// The base URL for realtime session requests in this environment.
    var realtimeApiBaseURL: URL {
        switch self {
        case .china:
            apiBaseURL
        case .global:
            HuanjingEndpoint.apiBaseURL
        }
    }
}
