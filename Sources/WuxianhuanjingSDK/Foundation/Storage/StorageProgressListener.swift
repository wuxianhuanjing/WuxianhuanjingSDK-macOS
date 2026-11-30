//
//  StorageProgressListener.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The storage progress callback receiving completed and total byte counts.
typealias StorageProgressListener =
    @Sendable (
        _ completedBytes: Int64,
        _ totalBytes: Int64
    ) -> Void
