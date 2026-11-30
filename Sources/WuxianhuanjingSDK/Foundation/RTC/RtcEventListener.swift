//
//  RtcEventListener.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Receives RTC media and data signaling events.
protocol RtcEventListener: AnyObject {

    /// Receives remote user video publication state changes.
    ///
    /// - Parameters:
    ///   - userID: The remote RTC user identifier.
    ///   - published: Whether video is currently published.
    @MainActor
    func onRemoteVideoPublished(
        userID: String,
        published: Bool
    )

    /// Receives errors preventing the RTC connection or signaling transport from continuing.
    ///
    /// - Parameter error: The connection or signaling transport error.
    @MainActor
    func onRtcFailure(
        _ error: HuanjingError
    )
}
