# Opostal

A SwiftUI messenger for iOS 26 with native Liquid Glass surfaces. Built with taste — restrained palette, soft structuralism, deterministic typography, spring physics, no AI tells.

## What's inside

- **SwiftUI app** targeting iOS 26 (uses `.glassEffect()` and `GlassEffectContainer`)
- **Tabs:** Chats / Stories / Calls / Settings
- **Local-first mock store** so the app runs end-to-end with no backend
- **Liquid Glass** on the tab bar, the floating compose pill, message bubbles, and modals
- **Dark + Light** with carefully tuned neutrals (off-black `#0B0B0E`, warm cream `#FBFAF6`)

## Project layout

```
Opostal/
  App/                    OpostalApp.swift, RootView.swift, AppStore.swift
  Theme/                  Palette.swift, Typography.swift, Motion.swift
  Components/             GlassPill.swift, GlassCard.swift, Avatar.swift, ...
  Features/
    Chats/                ChatsListView.swift, ConversationView.swift, ComposerBar.swift
    Stories/              StoriesView.swift, StoryRing.swift
    Calls/                CallsView.swift
    Settings/             SettingsView.swift, ProfileHeader.swift
  Models/                 Conversation.swift, Message.swift, User.swift
  Mock/                   MockData.swift
Resources/
  Assets.xcassets/
  Info.plist
project.yml               XcodeGen manifest (so you don't need an .xcodeproj in git)
.github/workflows/ios.yml CI: builds an unsigned .ipa artifact
```

## Build locally (you need a Mac with Xcode 26+)

```bash
brew install xcodegen
xcodegen generate
open Opostal.xcodeproj
```

Then in Xcode: select the `Opostal` scheme and an iOS 26 simulator and hit Run.

## How do I get this onto my iPhone?

You have three options, in order of pain:

### 1. Xcode (free, easiest if you have a Mac)
1. Open `Opostal.xcodeproj` in Xcode.
2. Select the `Opostal` target → Signing & Capabilities → check **Automatically manage signing** and pick your Apple ID team (free Apple IDs work).
3. Plug in your iPhone, select it as the run destination, hit Run. The app will install and run for 7 days.

### 2. Xcode Cloud / paid Apple Developer ($99/year)
With a paid Apple Developer account you can sign the IPA produced by CI properly and distribute via TestFlight.

### 3. Sideload the unsigned IPA built by CI
The GitHub Actions workflow in `.github/workflows/ios.yml` produces an **unsigned** `Opostal-unsigned.ipa` artifact on every push. To install on your iPhone you must sign it yourself with one of:
- **AltStore / SideStore** (free Apple ID, 7-day re-sign)
- **Sideloadly** (free Apple ID, 7-day re-sign)
- **ESign / TrollStore** (jailbreak / specific iOS versions only)

Apple does not allow installing arbitrary unsigned IPAs on stock iOS — there is no way around this from a Linux CI runner alone.

## Design notes

The visual language follows two skills from the workspace:
- `taste-skill/skills/taste-skill` — anti-slop rules: no Inter, no neon glows, no generic 3-card rows, spring physics everywhere, isolated motion components.
- `taste-skill/skills/soft-skill` — Soft Structuralism vibe: warm neutrals, massive whitespace, double-bezel cards, fluid hamburger reveal.

Liquid Glass surfaces:
- Tab bar uses `GlassEffectContainer` so the four tab pills morph into one continuous glass shape on selection.
- Outgoing message bubbles use `.glassEffect(.regular.tint(.accent))` so the user's own messages refract the wallpaper underneath.
- The composer is a floating pill anchored above the keyboard, with `.glassEffect(.regular.interactive())` so it reacts to touch.

## License

MIT.
