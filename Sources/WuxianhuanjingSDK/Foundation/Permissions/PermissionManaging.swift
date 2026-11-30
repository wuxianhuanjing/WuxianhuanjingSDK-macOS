//
//  PermissionManaging.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Defines permission checks and requests required by the SDK.
protocol PermissionManaging: Sendable {

    /// Ensures camera access, requesting system permission if not yet determined.
    ///
    /// - Throws: A camera permission error if access is denied, restricted, or authorization fails.
    func ensureCameraPermission() async throws

    /// Ensures microphone access, requesting system permission if not yet determined.
    ///
    /// - Throws: A microphone permission error if access is denied, restricted, or authorization fails.
    func ensureMicrophonePermission() async throws
}
