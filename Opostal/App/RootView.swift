import SwiftUI

/// Root container. Owns the custom glass tab bar so the four tab pills can morph
/// into one continuous Liquid Glass shape via `GlassEffectContainer`.
struct RootView: View {
    @EnvironmentObject private var store: AppStore
    @State private var tab: Tab = .chats

    enum Tab: Hashable, CaseIterable {
        case chats, stories, calls, settings
        var title: String {
            switch self {
            case .chats:    return "Chats"
            case .stories:  return "Stories"
            case .calls:    return "Calls"
            case .settings: return "You"
            }
        }
        var icon: String {
            switch self {
            case .chats:    return "bubble.left.and.bubble.right"
            case .stories:  return "circle.dashed"
            case .calls:    return "phone"
            case .settings: return "person.crop.circle"
            }
        }
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch tab {
                case .chats:    ChatsListView()
                case .stories:  StoriesView()
                case .calls:    CallsView()
                case .settings: SettingsView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Palette.canvas.ignoresSafeArea())

            GlassTabBar(selected: $tab)
                .padding(.horizontal, 16)
                .padding(.bottom, 6)
        }
    }
}
