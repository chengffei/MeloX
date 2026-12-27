import Foundation

/// 个人版：只更新本机的最近播放，不向网易云上报听歌记录。
@MainActor
final class PlaybackHistoryRecorder {
    private let settings: AppSettings
    private let onRecorded: (Song) -> Void

    init(
        settings: AppSettings,
        onRecorded: @escaping (Song) -> Void = { _ in }
    ) {
        self.settings = settings
        self.onRecorded = onRecorded
    }

    func recordRecentPlayback(song: Song) {
        guard !settings.cookie.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        onRecorded(song)
    }
}
