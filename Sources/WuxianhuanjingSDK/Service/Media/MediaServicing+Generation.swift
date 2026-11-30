//
//  MediaServicing+Generation.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import CoreGraphics

public extension MediaServicing {

    /// Resolves a generation canvas using this service's model rules by default.
    func resolveGenerationSize(
        _ size: CGSize
    ) throws -> CGSize {
        try MediaService(model: model).resolveGenerationSize(size)
    }
}
