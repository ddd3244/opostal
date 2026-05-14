import SwiftUI

struct CallsView: View {
    @EnvironmentObject private var store: AppStore

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                SectionHeader(eyebrow: "Recent",
                              title: "Calls",
                              trailing: AnyView(NewCallButton()))

                LazyVStack(spacing: 0) {
                    ForEach(store.calls) { call in
                        CallRow(call: call)
                        if call.id != store.calls.last?.id {
                            Divider().background(Palette.hairline).padding(.leading, 84)
                        }
                    }
                }
                .padding(.horizontal, 12)

                Color.clear.frame(height: 96)
            }
        }
        .scrollIndicators(.hidden)
    }
}

private struct CallRow: View {
    let call: CallRecord

    var body: some View {
        HStack(spacing: 14) {
            Avatar(user: call.peer, size: 48, ring: .presence(call.peer.status))
            VStack(alignment: .leading, spacing: 3) {
                Text(call.peer.name)
                    .font(Type.title(16))
                    .foregroundStyle(call.direction == .missed ? Color.red.opacity(0.85) : Palette.ink)
                HStack(spacing: 6) {
                    Image(systemName: directionIcon)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(directionColor)
                    Text(metaText)
                        .font(Type.caption(12))
                        .foregroundStyle(Palette.inkMuted)
                }
            }
            Spacer()
            Image(systemName: call.kind == .video ? "video" : "phone")
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(Palette.accent)
                .frame(width: 40, height: 40)
                .background {
                    if #available(iOS 26.0, *) {
                        Circle().fill(.clear).glassEffect(.regular.interactive(), in: .circle)
                    } else {
                        Circle().fill(.ultraThinMaterial)
                    }
                }
                .overlay(Circle().stroke(Palette.hairline, lineWidth: 1))
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 8)
    }

    private var directionIcon: String {
        switch call.direction {
        case .incoming: return "arrow.down.left"
        case .outgoing: return "arrow.up.right"
        case .missed:   return "arrow.down.left"
        }
    }
    private var directionColor: Color {
        switch call.direction {
        case .incoming, .outgoing: return Palette.inkMuted
        case .missed:              return .red.opacity(0.8)
        }
    }
    private var metaText: String {
        let when = relative(call.startedAt)
        if let d = call.duration {
            return "\(when) · \(formatted(d))"
        }
        switch call.direction {
        case .missed:   return "\(when) · Missed"
        default:        return when
        }
    }
    private func formatted(_ d: TimeInterval) -> String {
        let total = Int(d)
        let m = total / 60, s = total % 60
        return String(format: "%d:%02d", m, s)
    }
    private func relative(_ date: Date) -> String {
        let f = RelativeDateTimeFormatter()
        f.unitsStyle = .abbreviated
        return f.localizedString(for: date, relativeTo: Date())
    }
}

private struct NewCallButton: View {
    var body: some View {
        Image(systemName: "phone.badge.plus")
            .font(.system(size: 17, weight: .medium))
            .frame(width: 44, height: 44)
            .foregroundStyle(Palette.ink)
            .background {
                if #available(iOS 26.0, *) {
                    Circle().fill(.clear).glassEffect(.regular.interactive(), in: .circle)
                } else {
                    Circle().fill(.ultraThinMaterial)
                }
            }
            .overlay(Circle().stroke(Palette.hairline, lineWidth: 1))
            .padding(.trailing, 20)
    }
}
