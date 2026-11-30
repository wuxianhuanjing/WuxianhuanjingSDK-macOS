//
//  StorageUploadSource.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Binary data or a local file supported by object storage uploads.
enum StorageUploadSource: Equatable, Sendable {

    /// Uploads in-memory data.
    case data(Data)

    /// Uploads a local file.
    case file(URL)
}
