//
//  HuanjingRealtimeErrorManager.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Logs realtime errors and forwards background failures to the lifecycle manager for lifecycle termination.
final class HuanjingRealtimeErrorManager: @unchecked Sendable {

    /// Receives runtime errors, cleanup scope, and a validity callback to terminate the corresponding lifecycle.
    typealias FailureHandler =
        @Sendable (
            HuanjingError, HuanjingRealtimeLifecycleManager.TerminationScope, @escaping @Sendable () -> Bool
        ) async -> Void

    /// The lock protecting failure revisions and the failure handler.
    private let lock = NSLock()

    /// The revision used to reject failures from previous media bindings.
    private var mediaRevision = UUID()

    /// The revision used to reject failures from previous connections.
    private var connectionRevision = UUID()

    /// The handler that forwards current failures to lifecycle termination.
    private var failureHandler: FailureHandler?

    /// Sets the runtime failure termination callback.
    ///
    /// - Parameter handler: The callback receiving the error, cleanup scope, and lifecycle validity check.
    func setFailureHandler(
        _ handler: @escaping FailureHandler
    ) {
        lock.withLock { failureHandler = handler }
    }

    /// Invalidates unhandled failures from a completed lifecycle.
    ///
    /// - Parameter target: The cleaned resource scope; connection cleanup invalidates connection failures, while full
    ///   cleanup also invalidates media failures.
    func invalidatePendingFailures(
        target: HuanjingRealtimeLifecycleManager.TerminationScope = .all
    ) {
        guard target != .generation else { return }
        lock.withLock {
            connectionRevision = UUID()
            if target == .all { mediaRevision = UUID() }
        }
    }

    /// Forwards runtime failures asynchronously; only logs when no cleanup scope or handler is supplied.
    ///
    /// - Parameters:
    ///   - error: The runtime error to handle.
    ///   - target: The affected resource scope; `nil` leaves the lifecycle running.
    func forward(
        _ error: HuanjingError,
        target: HuanjingRealtimeLifecycleManager.TerminationScope? = nil
    ) {
        let (revision, handler) = lock.withLock {
            (target == .all ? mediaRevision : connectionRevision, failureHandler)
        }
        Task { [self] in
            guard let target, let handler else {
                await report(error)
                return
            }
            await handler(
                error,
                target,
                { [weak self] in
                    guard let self else { return false }
                    return lock.withLock {
                        (target == .all ? mediaRevision : connectionRevision) == revision
                    }
                }
            )
        }
    }

    /// Logs the code and message of a realtime error.
    ///
    /// - Parameter error: The SDK error to log.
    func report(
        _ error: HuanjingError
    ) async {
        HuanjingLogger.realtime.error(
            message: "实时服务错误 (Realtime Service Error)\n"
                + "├─ \(HuanjingLogger.localized("错误码：", "Error Code: "))\(error.code.rawValue)\n"
                + "└─ \(HuanjingLogger.localized("信息：", "Message: "))\(error.message)"
        )
    }
}
