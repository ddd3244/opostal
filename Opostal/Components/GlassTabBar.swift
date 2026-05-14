import SwiftUI

/// Floating Liquid Glass tab bar. The four pills live inside a single
/// `GlassEffectContainer` so when the selection moves, the glass shape
/// fluidly morphs from one cell to another (iOS 26 native behavior).
struct GlassTabBar: View {
    @Binding var selected: RootView.Tab
    @Namespace private var glassNamespace

    var body: some View {
        // Only `iOS 26+` exposes GlassEffectContainer / glassEffect. We branch so
        // the file still compiles with older SDKs (CI uses Xcode 26+ but be safe).
        if #available(iOS 26.0, *) {
            GlassEffectContainer(spacing: 8) {
                HStack(spacing: 6) {
                    ForEach(RootView.Tab.allCases, id: \.self) { tab in
                        TabPill(tab: tab,
                                isSelected: selected == tab,
                                namespace: glassNamespace,
                                onTap: {
                                    withAnimation(Motion.tabMorph) {
                                        selected = tab
                                    }
                                })
                    }
                }
                .padding(.horizontal, 6)
                .padding(.vertical, 6)
            }
            .frame(maxWidth: .infinity)
        } else {
            FallbackTabBar(selected: $selected)
        }
    }
}

@available(iOS 26.0, *)
private struct TabPill: View {
    let tab: RootView.Tab
    let isSelected: Bool
    let namespace: Namespace.ID
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 8) {
                Image(systemName: tab.icon)
                    .font(.system(size: 17, weight: .medium))
                if isSelected {
                    Text(tab.title)
                        .font(.system(size: 15, weight: .semibold))
                        .transition(.asymmetric(
                            insertion: .scale(scale: 0.9).combined(with: .opacity),
                            removal: .scale(scale: 0.9).combined(with: .opacity)
                        ))
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .padding(.horizontal, isSelected ? 18 : 12)
            .foregroundStyle(isSelected ? Palette.ink : Palette.inkMuted)
            .glassEffect(
                isSelected
                    ? .regular.tint(Palette.accent.opacity(0.18)).interactive()
                    : .regular.interactive(),
                in: .capsule
            )
            .glassEffectID(tab, in: namespace)
        }
        .buttonStyle(.plain)
        .sensoryFeedback(.selection, trigger: isSelected)
    }
}

/// Pre-iOS 26 fallback. Plain capsule with materials, no morph.
private struct FallbackTabBar: View {
    @Binding var selected: RootView.Tab
    var body: some View {
        HStack(spacing: 6) {
            ForEach(RootView.Tab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(Motion.tabMorph) { selected = tab }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: tab.icon)
                        if selected == tab {
                            Text(tab.title).font(.system(size: 15, weight: .semibold))
                        }
                    }
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .background(
                        Capsule().fill(selected == tab ? Palette.accent.opacity(0.16) : Color.clear)
                    )
                }
                .buttonStyle(.plain)
                .foregroundStyle(selected == tab ? Palette.ink : Palette.inkMuted)
            }
        }
        .padding(6)
        .background(.ultraThinMaterial, in: Capsule())
        .overlay(Capsule().stroke(Palette.hairline, lineWidth: 1))
    }
}
