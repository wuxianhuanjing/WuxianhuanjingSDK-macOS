# 无限幻境 macOS SDK

在你的 macOS App 里接入无限幻境的实时视频生成。完整文档见 <https://wuxianhuanjing.com/platform/docs>。

- macOS 13.0+，Swift 6，Xcode 26+；Apple 芯片与 Intel 均支持。
- 模块名 `WuxianhuanjingSDK`（与 iOS 相同），通过 Swift Package Manager 安装。

## 鉴权

```
你的服务端 ──API 密钥 mk_──▶ POST /open/v1/client-tokens ──▶ 客户端令牌 ct_ ──▶ App 里的 SDK
```

API 密钥只放在你的服务端。App 通过 `tokenProvider` 向你的服务端要客户端令牌；令牌到期前 SDK 会自动再要一次，不会打断正在进行的生成。

## 安装

Swift Package Manager：在 Xcode 里 File › Add Package Dependencies，填入 `https://github.com/wuxianhuanjing/WuxianhuanjingSDK-macOS.git`，选择版本 1.0.2（或更高），把 `WuxianhuanjingSDK` 加到 App 目标。

App 开了沙盒时，在 entitlements 里打开：

| 权限 | 用途 |
| --- | --- |
| `com.apple.security.network.client` | 访问接口与实时视频 |
| `com.apple.security.device.camera` | 摄像头 |
| `com.apple.security.device.audio-input` | 麦克风（需要时） |

并在 Info.plist 里添加 `NSCameraUsageDescription`（使用麦克风时再加 `NSMicrophoneUsageDescription`）。

## 快速开始

```swift
import WuxianhuanjingSDK

let client = try await HuanjingClient.create {
    // 调用你自己的后端，后端再用 API 密钥调用 POST /open/v1/client-tokens。
    let result = try await MyBackend.issueRealtimeToken()
    return HuanjingClientToken(token: result.token, expiresAt: result.expiresAt)
}

let realtime = client.createRealtimeManager(
    options: RealtimeConfiguration(model: .standard) // 1.1；.lite 为 1.1-Lite（默认画面 1280×704）
)

let videoView = HuanjingRealtimeDualVideoView(frame: view.bounds)
view.addSubview(videoView)

let localStream = try await realtime.createLocalCameraStream(
    videoFormat: .resolution1920x1080,
    camera: .position(.front)
)
videoView.localTrack = localStream.videoTrack

let remoteStream = try await realtime.startGeneration(
    localStream: localStream,
    context: RealtimeContext(prompt: "视频中角色替换成参考图中角色", referencePath: "<参考图地址>")
)
videoView.remoteTrack = remoteStream.videoTrack

// 不再需要时
await realtime.close()
```

## 结果美颜（可选）

对生成画面做美颜时，美颜在一个独立的 XPC 服务里运行，需要在 App 里加一个 XPC 服务目标：

1. Xcode 里 File › New › Target › XPC Service，产物名必须是 `HuanjingRealtimeBeautyWorker`（SDK 按 `Contents/XPCServices/HuanjingRealtimeBeautyWorker.xpc` 查找）。
2. 给这个目标添加依赖 `WuxianhuanjingRealtimeBeautyWorkerSupport`（SPM 产物），入口文件只需要：

   ```swift
   import WuxianhuanjingRealtimeBeautyWorkerSupport

   HuanjingRealtimeBeautyWorker.run()
   ```

3. Info.plist 的 `XPCService` 里设 `ServiceType` 为 `Application`、`RunLoopType` 为 `dispatch_main`；App 开沙盒时，这个目标也要开 `com.apple.security.app-sandbox`。
4. 确认它被嵌入到 App 的 `Contents/XPCServices/`（Embed XPC Services）。

不用结果美颜时不需要这一步。

## 计费

- 按实际连接时长计费：从建立连接开始，到断开连接为止，按秒计；1.1 为 1 积分/秒，1.1-Lite 为 0.6 积分/秒。
- 积分用完（余额不会扣成负数）、到达单次最长时长（默认 3600 秒）或 35 秒没有心跳时，平台结束会话；失联时计费到平台结束会话为止。
- 联调与正式使用的计费规则相同。
