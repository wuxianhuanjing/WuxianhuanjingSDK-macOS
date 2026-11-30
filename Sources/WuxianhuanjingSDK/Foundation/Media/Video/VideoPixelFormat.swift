//
//  VideoPixelFormat.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Pixel formats supported by neutral video frames.
enum VideoPixelFormat: String, CaseIterable, Sendable {

    /// Biplanar 4:2:0 with Y and interleaved UV planes.
    case nv12

    /// Blue, green, red, and alpha pixels.
    case bgra
}
