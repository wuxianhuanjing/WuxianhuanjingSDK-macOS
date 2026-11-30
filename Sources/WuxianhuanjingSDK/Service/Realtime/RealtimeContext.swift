//
//  RealtimeContext.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Text and reference context for one realtime generation task.
public struct RealtimeContext: Equatable, Sendable {

    /// The realtime generation text prompt.
    public let prompt: String

    /// The optional remote path of an uploaded reference image.
    public let referencePath: String?

    /// Creates realtime generation conditions.
    ///
    /// - Parameters:
    ///   - prompt: The realtime generation text prompt.
    ///   - referencePath: The reference image remote path; `nil` or whitespace omits the image.
    public init(
        prompt: String,
        referencePath: String? = nil
    ) {
        self.prompt = prompt.trimmingCharacters(in: .whitespacesAndNewlines)
        let normalizedReferencePath = referencePath?.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        self.referencePath =
            normalizedReferencePath?.isEmpty == false
            ? normalizedReferencePath
            : nil
    }
}
