import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: AppStore

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                SectionHeader(eyebrow: "Profile",
                              title: "You",
                              trailing: AnyView(EmptyView()))

                ProfileHeader()
                    .padding(.horizontal, 20)

                VStack(spacing: 14) {
                    GlassCard {
                        VStack(spacing: 0) {
                            SettingsRow(icon: "moon.stars",
                                        title: "Appearance",
                                        trailing: AnyView(AppearancePicker()))
                            Divider().background(Palette.hairline)
                            SettingsRow(icon: "bell",
                                        title: "Notifications",
                                        trailing: AnyView(Chevron()))
                            Divider().background(Palette.hairline)
                            SettingsRow(icon: "lock",
                                        title: "Privacy",
                                        trailing: AnyView(Chevron()))
                        }
                    }

                    GlassCard {
                        VStack(spacing: 0) {
                            SettingsRow(icon: "paintpalette",
                                        title: "Chat wallpaper",
                                        trailing: AnyView(Chevron()))
                            Divider().background(Palette.hairline)
                            SettingsRow(icon: "speaker.wave.2",
                                        title: "Sounds & haptics",
                                        trailing: AnyView(Chevron()))
                            Divider().background(Palette.hairline)
                            SettingsRow(icon: "internaldrive",
                                        title: "Storage",
                                        trailing: AnyView(Text("412 MB").font(Type.caption(13)).foregroundStyle(Palette.inkMuted)))
                        }
                    }

                    GlassCard {
                        VStack(spacing: 0) {
                            SettingsRow(icon: "questionmark.circle",
                                        title: "Help center",
                                        trailing: AnyView(Chevron()))
                            Divider().background(Palette.hairline)
                            SettingsRow(icon: "envelope",
                                        title: "Contact support",
                                        trailing: AnyView(Chevron()))
                        }
                    }

                    Text("Opostal v1.0.0 · build 1")
                        .font(Type.monoSmall)
                        .foregroundStyle(Palette.inkMuted)
                        .padding(.top, 8)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 96)
            }
        }
        .scrollIndicators(.hidden)
    }
}

private struct AppearancePicker: View {
    @EnvironmentObject private var store: AppStore
    var body: some View {
        Menu {
            ForEach(AppStore.Appearance.allCases) { a in
                Button {
                    withAnimation(Motion.primary) { store.preferredAppearance = a }
                } label: {
                    if store.preferredAppearance == a {
                        Label(a.label, systemImage: "checkmark")
                    } else {
                        Text(a.label)
                    }
                }
            }
        } label: {
            HStack(spacing: 6) {
                Text(store.preferredAppearance.label)
                    .font(Type.caption(13))
                    .foregroundStyle(Palette.inkMuted)
                Image(systemName: "chevron.up.chevron.down")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(Palette.inkMuted)
            }
        }
    }
}

private struct Chevron: View {
    var body: some View {
        Image(systemName: "chevron.right")
            .font(.system(size: 13, weight: .medium))
            .foregroundStyle(Palette.inkMuted)
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let trailing: AnyView

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .frame(width: 30, height: 30)
                .foregroundStyle(Palette.ink)
                .background(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(Palette.accent.opacity(0.10))
                )
            Text(title)
                .font(Type.body(15))
                .foregroundStyle(Palette.ink)
            Spacer()
            trailing
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 4)
    }
}
