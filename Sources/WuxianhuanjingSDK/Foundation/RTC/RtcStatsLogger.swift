//
//  RtcStatsLogger.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Writes Agora RTC runtime statistics to consistent Huanjing debug logs.
enum RtcStatsLogger {

    /// Logs upstream video metrics when performance logging is enabled.
    ///
    /// - Parameter video: The current upstream video statistics.
    static func logUplinkVideoStatistics(
        _ video: UplinkVideoStatistics
    ) {
        HuanjingLogger.rtc.debug(
            message: uplinkVideoStatisticsMessage(video),
            option: .performance
        )
    }

    /// Formats upstream statistics logs.
    ///
    /// - Parameter video: The current upstream video statistics.
    ///
    /// - Returns: The upstream log body with localized field names.
    static func uplinkVideoStatisticsMessage(
        _ video: UplinkVideoStatistics
    ) -> String {
        """
        视频上行统计 (Video Uplink Statistics)
        ├─ \(HuanjingLogger.localized("分辨率：", "Resolution: "))\(resolution(video.width, video.height))
        ├─ \(HuanjingLogger.localized("发送码率：", "Send Bitrate: "))\(value(video.bitrateKbps, unit: "kbps"))
        ├─ \(HuanjingLogger.localized("采集帧率：", "Capture Frame Rate: "))\(value(video.captureFrameRate, unit: "fps"))
        ├─ \(HuanjingLogger.localized("编码帧率：", "Encode Frame Rate: "))\(value(video.encodeFrameRate, unit: "fps"))
        ├─ \(HuanjingLogger.localized("发送帧率：", "Send Frame Rate: "))\(value(video.sendFrameRate, unit: "fps"))
        └─ \(HuanjingLogger.localized("视频丢包率：", "Video Packet Loss: "))\(value(video.packetLossPercent, unit: "%"))
        """
    }

    /// Logs downstream video metrics when performance logging is enabled.
    ///
    /// - Parameter video: The current downstream video statistics.
    static func logDownlinkVideoStatistics(
        _ video: DownlinkVideoStatistics
    ) {
        HuanjingLogger.rtc.debug(
            message: downlinkVideoStatisticsMessage(video),
            option: .performance
        )
    }

    /// Formats downstream statistics logs.
    ///
    /// - Parameter video: The current downstream video statistics.
    ///
    /// - Returns: The downstream log body with localized field names.
    static func downlinkVideoStatisticsMessage(
        _ video: DownlinkVideoStatistics
    ) -> String {
        """
        视频下行统计 (Video Downlink Statistics)
        ├─ \(HuanjingLogger.localized("分辨率：", "Resolution: "))\(resolution(video.width, video.height))
        ├─ \(HuanjingLogger.localized("接收码率：", "Receive Bitrate: "))\(value(video.bitrateKbps, unit: "kbps"))
        ├─ \(HuanjingLogger.localized("解码帧率：", "Decode Frame Rate: "))\(value(video.decodeFrameRate, unit: "fps"))
        ├─ \(HuanjingLogger.localized("渲染帧率：", "Render Frame Rate: "))\(value(video.renderFrameRate, unit: "fps"))
        ├─ \(HuanjingLogger.localized("视频丢包率：", "Video Packet Loss: "))\(value(video.packetLossPercent, unit: "%"))
        └─ \(HuanjingLogger.localized("端到端时延：", "End-to-End Delay: "))\(value(video.endToEndDelayMs, unit: "ms"))
        """
    }

    /// Formats available video dimensions.
    ///
    /// - Parameters:
    ///   - width: The pixel width; `nil` when unavailable.
    ///   - height: The pixel height; `nil` when unavailable.
    ///
    /// - Returns: The width and height text, or a placeholder if either value is unavailable.
    private static func resolution(
        _ width: Int?,
        _ height: Int?
    ) -> String {
        guard let width, let height else { return "—" }
        return "\(width) × \(height)"
    }

    /// Appends a unit to available metrics.
    ///
    /// - Parameters:
    ///   - number: The metric value; `nil` when unavailable.
    ///   - unit: The metric unit.
    ///
    /// - Returns: The value with its unit, or an unavailable placeholder.
    private static func value(
        _ number: Int?,
        unit: String
    ) -> String {
        number.map { "\($0) \(unit)" } ?? "—"
    }
}
