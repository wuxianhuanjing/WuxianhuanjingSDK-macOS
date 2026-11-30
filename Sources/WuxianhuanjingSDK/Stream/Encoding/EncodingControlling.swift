//
//  EncodingControlling.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Defines realtime video encoding configuration capabilities.
protocol EncodingControlling: Sendable {

    /// Validates video format and applies resolved RTC encoding parameters.
    ///
    /// - Parameter videoFormat: The format containing dimensions, frame rate, optional bitrate, and encoding
    ///   preferences.
    ///
    /// - Throws: An error on invalid format, default bitrate resolution failure, or RTC configuration failure.
    func configure(
        _ videoFormat: RealtimeVideoFormat
    ) throws
}
