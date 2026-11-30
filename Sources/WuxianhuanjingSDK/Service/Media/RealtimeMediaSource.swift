//
//  RealtimeMediaSource.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Local media sources supported by a realtime generation model.
public enum RealtimeMediaSource: String, CaseIterable, Sendable {

    /// Camera input.
    case camera

    /// Video frames supplied by your app.
    case external

    /// Video file input.
    case video

    /// Image input.
    case image
}
