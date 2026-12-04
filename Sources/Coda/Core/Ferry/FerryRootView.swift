import SwiftUI

/// Ferry 的根视图。放在 CodaCore 内是为了直接复用核心 API（它们都是 internal），
/// 外层 App 只负责把它挂到 WindowGroup 上。
public struct FerryRootView: View {
    @StateObject private var player = PlayerService.shared
    @StateObject private var account = AccountStore.shared
    @StateObject private var settings = SettingsManager.shared
    @StateObject private var toasts = ToastCenter.shared

    public init() {}

    public var body: some View {
        TabView {
            FerryTransferView()
                .tabItem { Label("转存", systemImage: "arrow.down.circle") }
            FerryTasksView()
                .tabItem { Label("任务", systemImage: "list.bullet.rectangle") }
            FerrySourcesView()
                .tabItem { Label("音源", systemImage: "antenna.radiowaves.left.and.right") }
            FerrySettingsView()
                .tabItem { Label("设置", systemImage: "gearshape") }
        }
        .environmentObject(player)
        .environmentObject(account)
        .environmentObject(settings)
        .environmentObject(toasts)
    }
}
