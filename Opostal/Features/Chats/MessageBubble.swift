import SwiftUI

struct MessageBubble: View {
    let item: BubbleItem
    let me: User

    private var isMine: Bool { item.message.authorID == me.id }

    var body: some View {
        HStack {
            if isMine { Spacer(minLength: 60) }

            VStack(alignment: isMine ? .trailing : .leading, spacing: 4) {
                bubble
                if item.isLastOfRun {
                    HStack(spacing: 4) {
                        if isMine { Spacer() }
                        Text(timestamp(item.message.sentAt))
                            .font(Type.monoSmall)
                            .foregroundStyle(Palette.inkMuted)
                        if isMine {
                            DeliveryGlyph(state: item.message.delivery)
                        }
                        if !isMine { Spacer() }
                    }
                    .padding(.horizontal, 10)
                }
            }

            if !isMine { Spacer(minLength: 60) }
        }
    }

    @ViewBuilder
    private var bubble: some View {
        let shape = BubbleShape(mine: isMine,
                                isFirstOfRun: item.isFirstOfRun,
                                isLastOfRun: item.isLastOfRun)

        Text(item.message.body)
            .font(Type.body(15.5))
            .foregroundStyle(isMine ? Color.white : Palette.ink)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background {
                if isMine {
                    if #available(iOS 26.0, *) {
                        shape
                            .fill(Palette.accent)
                            .glassEffect(.regular.tint(Palette.accent.opacity(0.5)).interactive(),
                                         in: shape)
                    } else {
                        shape.fill(Palette.accent)
                    }
                } else {
                    if #available(iOS 26.0, *) {
                        shape
                            .fill(.clear)
                            .glassEffect(.regular.interactive(), in: shape)
                            .background(shape.fill(Palette.surface.opacity(0.55)))
                    } else {
                        shape.fill(Palette.surface.opacity(0.92))
                    }
                }
            }
            .overlay(
                shape.stroke(isMine ? Color.white.opacity(0.10) : Palette.hairline, lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
            .frame(maxWidth: 320, alignment: isMine ? .trailing : .leading)
    }

    private func timestamp(_ d: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "HH:mm"
        return f.string(from: d)
    }
}

private struct DeliveryGlyph: View {
    let state: Message.Delivery
    var body: some View {
        switch state {
        case .sending:    Image(systemName: "clock").font(.system(size: 10)).foregroundStyle(Palette.inkMuted)
        case .sent:       Image(systemName: "checkmark").font(.system(size: 10, weight: .semibold)).foregroundStyle(Palette.inkMuted)
        case .delivered:  Image(systemName: "checkmark.circle").font(.system(size: 10, weight: .semibold)).foregroundStyle(Palette.inkMuted)
        case .read:       Image(systemName: "checkmark.circle.fill").font(.system(size: 10, weight: .semibold)).foregroundStyle(Palette.accent)
        case .failed:     Image(systemName: "exclamationmark.circle").font(.system(size: 10, weight: .semibold)).foregroundStyle(.red)
        }
    }
}

/// Asymmetric bubble corners — sharper "tail" corner on the run side.
struct BubbleShape: Shape {
    let mine: Bool
    let isFirstOfRun: Bool
    let isLastOfRun: Bool

    func path(in rect: CGRect) -> Path {
        let large: CGFloat = 20
        let small: CGFloat = 6

        var topLeft = large
        var topRight = large
        var bottomLeft = large
        var bottomRight = large

        if mine {
            if !isFirstOfRun { topRight = small }
            if !isLastOfRun  { bottomRight = small }
        } else {
            if !isFirstOfRun { topLeft = small }
            if !isLastOfRun  { bottomLeft = small }
        }

        return RoundedCornerPath.path(in: rect,
                                      topLeft: topLeft,
                                      topRight: topRight,
                                      bottomLeft: bottomLeft,
                                      bottomRight: bottomRight)
    }
}

/// Helper for asymmetric corner radii since SwiftUI's RoundedRectangle is uniform.
enum RoundedCornerPath {
    static func path(in rect: CGRect,
                     topLeft: CGFloat,
                     topRight: CGFloat,
                     bottomLeft: CGFloat,
                     bottomRight: CGFloat) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + topLeft, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - topRight, y: rect.minY))
        path.addArc(center: CGPoint(x: rect.maxX - topRight, y: rect.minY + topRight),
                    radius: topRight, startAngle: .degrees(-90), endAngle: .degrees(0), clockwise: false)
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - bottomRight))
        path.addArc(center: CGPoint(x: rect.maxX - bottomRight, y: rect.maxY - bottomRight),
                    radius: bottomRight, startAngle: .degrees(0), endAngle: .degrees(90), clockwise: false)
        path.addLine(to: CGPoint(x: rect.minX + bottomLeft, y: rect.maxY))
        path.addArc(center: CGPoint(x: rect.minX + bottomLeft, y: rect.maxY - bottomLeft),
                    radius: bottomLeft, startAngle: .degrees(90), endAngle: .degrees(180), clockwise: false)
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + topLeft))
        path.addArc(center: CGPoint(x: rect.minX + topLeft, y: rect.minY + topLeft),
                    radius: topLeft, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
        path.closeSubpath()
        return path
    }
}
