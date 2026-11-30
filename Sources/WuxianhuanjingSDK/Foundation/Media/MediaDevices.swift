//
//  MediaDevices.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Queries local media devices independently of credentials, capture, and realtime connections.
public enum MediaDevices {

    /// Lists camera devices without starting capture or requesting camera permission.
    ///
    /// - Returns: The current camera devices, including their identifiers and default status.
    public static func listCameraDevices() async -> [CameraDevice] {
        await Task.detached {
            CameraDeviceDiscovery.availableCameraDevices()
        }.value
    }

    /// Lists audio inputs without starting capture or requesting microphone permission.
    ///
    /// Physical and virtual inputs are included. Your app can filter its own virtual outputs.
    /// Each call reads a fresh snapshot; unavailable device descriptions are omitted.
    ///
    /// - Returns: Inputs sorted by name, with stable UIDs and system default status.
    ///   Returns an empty array if the system device list cannot be read.
    public static func listMicrophoneDevices() async -> [MicrophoneDevice] {
        await Task.detached {
            MicrophoneDeviceDiscovery.list()
        }.value
    }
}
