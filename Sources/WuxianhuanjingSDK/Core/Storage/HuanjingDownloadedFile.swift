//
//  HuanjingDownloadedFile.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// A file downloaded to local storage.
public struct HuanjingDownloadedFile: Equatable, Sendable {

    /// The downloaded local file URL.
    public let fileURL: URL

    /// The downloaded file size in bytes.
    public let byteCount: Int64

    /// Creates a download result.
    init(
        fileURL: URL,
        byteCount: Int64
    ) {
        self.fileURL = fileURL
        self.byteCount = byteCount
    }
}
