//
//  MediaFrameListener.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Receives neutral video frames from the media layer.
typealias MediaVideoFrameListener = @Sendable (VideoFrame) throws -> Void

/// Receives neutral audio frames from the media layer.
typealias MediaAudioFrameListener = @Sendable (AudioFrame) throws -> Void
