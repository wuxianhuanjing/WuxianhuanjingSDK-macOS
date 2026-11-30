//
//  RealtimeCamera.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The camera input used to create a local camera stream.
public enum RealtimeCamera: Equatable, Sendable {

    /// Prefers a front or rear camera, falling back to the system default when unavailable.
    case position(CameraPosition)

    /// Uses the system default camera when the stream is created.
    case systemDefault

    /// Uses the camera identifier returned by `listCameraDevices()`.
    case device(id: String)
}
