//
//  HuanjingUploadedFile.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// A successfully uploaded remote file.
public struct HuanjingUploadedFile: Equatable, Sendable {

    /// The remote file URL.
    public let url: URL

    /// The file identifier in object storage.
    public let objectKey: String

    /// The optional entity tag returned by object storage.
    public let etag: String?

    /// Creates an upload result.
    init(
        url: URL,
        objectKey: String,
        etag: String?
    ) {
        self.url = url
        self.objectKey = objectKey
        self.etag = etag
    }
}
