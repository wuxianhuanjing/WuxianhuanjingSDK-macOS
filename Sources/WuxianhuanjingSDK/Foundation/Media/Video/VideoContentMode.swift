//
//  VideoContentMode.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The video content display mode within its rendering container.
public enum VideoContentMode: String, CaseIterable, Sendable {

    /// Fits all content proportionally, allowing empty space.
    case fit

    /// Fills the container proportionally, allowing cropping.
    case fill
}
