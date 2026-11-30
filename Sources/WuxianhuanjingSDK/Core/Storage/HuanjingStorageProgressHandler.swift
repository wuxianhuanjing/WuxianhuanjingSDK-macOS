//
//  HuanjingStorageProgressHandler.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Receives file upload or download progress.
///
/// - Parameter progress: Progress containing completed and total byte counts.
public typealias HuanjingStorageProgressHandler = @Sendable (Progress) -> Void
