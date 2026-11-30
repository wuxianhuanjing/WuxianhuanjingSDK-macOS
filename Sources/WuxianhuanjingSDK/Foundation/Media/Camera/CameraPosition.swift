//
//  CameraPosition.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The lens position used for camera capture.
public enum CameraPosition: String, CaseIterable, Sendable {

    /// The front camera.
    case front

    /// The rear camera.
    case back

    /// A camera that does not report a front or back position.
    case unspecified
}
