//
//  VideoFormat.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Fixed video frame dimensions and pixel format.
struct VideoFormat: Equatable, Sendable {

    /// The frame width, in pixels.
    let width: Int

    /// The frame height, in pixels.
    let height: Int

    /// The pixel layout.
    let pixelFormat: VideoPixelFormat

    /// Creates a pixel format with valid dimensions.
    ///
    /// - Parameters:
    ///   - width: The frame width in pixels; must be positive.
    ///   - height: The frame height in pixels; must be positive.
    ///   - pixelFormat: The frame data pixel format.
    ///
    /// - Throws: A configuration error for nonpositive width or height.
    init(
        width: Int,
        height: Int,
        pixelFormat: VideoPixelFormat
    ) throws {
        guard width > 0, height > 0 else {
            throw HuanjingError(
                code: .invalidConfiguration,
                message: "Video width and height must be positive integers"
            )
        }

        self.width = width
        self.height = height
        self.pixelFormat = pixelFormat
    }
}
