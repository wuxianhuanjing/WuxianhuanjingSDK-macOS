//
//  RtcVideoFrameObserver.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

@preconcurrency import AgoraRtcKit
import Foundation

/// Observes remote result pixels only. Native local preview is rendered directly by Agora.
final class RtcVideoFrameObserver: NSObject, AgoraVideoFrameDelegate, @unchecked Sendable {

    /// The lock protecting the current remote frame sink.
    private let stateLock = NSLock()

    /// The remote frame receiver protected by the state lock.
    private var remote: RtcRemoteVideoSink?

    /// Replaces the remote frame receiver without invoking it under the state lock.
    func setRemote(
        _ sink: RtcRemoteVideoSink?
    ) { stateLock.withLock { remote = sink } }

    /// Requests native NV12 pixel buffers.
    func getVideoFormatPreference() -> AgoraVideoFormat { .cvPixelNV12 }

    /// Requests frames immediately before remote rendering.
    func getObservedFramePosition() -> AgoraVideoFramePosition { .preRenderer }

    /// Observes pixels without modifying the native frame.
    func getVideoFrameProcessMode() -> AgoraVideoFrameProcessMode { .readOnly }

    /// Requests frames with rotation already applied.
    func getRotationApplied() -> Bool { true }

    /// Leaves incoming pixels unchanged by RTC rendering mirror settings.
    func getMirrorApplied() -> Bool { false }

    /// Forwards a remote frame after releasing the sink state lock.
    func onRenderVideoFrame(
        _ frame: AgoraOutputVideoFrame,
        uid: UInt,
        channelId: String
    ) -> Bool {
        stateLock.withLock { remote }?.onRenderVideoFrame(
            frame,
            uid: uid,
            channelId: channelId
        ) ?? true
    }
}
