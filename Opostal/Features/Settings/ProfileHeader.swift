import SwiftUI

struct ProfileHeader: View {
    @EnvironmentObject private var store: AppStore

    var body: some View {
        HStack(spacing: 16) {
            Avatar(user: store.me, size: 72)
            VStack(alignment: .leading, spacing: 4) {
                Text("Your account")
                    .eyebrow()
                Text(store.me.name)
                    .font(Type.title(22))
                    .foregroundStyle(Palette.ink)
                Text(store.me.handle)
                    .font(Type.body(14))
                    .foregroundStyle(Palette.inkMuted)
            }
            Spacer()
            Button {
                // intentionally empty: profile editing is out of scope
            } label: {
                HStack(spacing: 8) {
                    Text("Edit")
                        .font(Type.caption(13))
                        .foregroundStyle(Palette.ink)
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 11, weight: .semibold))
                        .frame(width: 22, height: 22)
                        .foregroundStyle(Palette.ink)
                        .background(Circle().fill(Palette.accent.opacity(0.18)))
                }
                .padding(.leading, 14)
                .padding(.trailing, 6)
                .padding(.vertical, 6)
                .background {
                    if #available(iOS 26.0, *) {
                        Capsule().fill(.clear).glassEffect(.regular.interactive(), in: .capsule)
                    } else {
                        Capsule().fill(.ultraThinMaterial)
                    }
                }
                .overlay(Capsule().stroke(Palette.hairline, lineWidth: 1))
            }
            .buttonStyle(.plain)
        }
    }
}
