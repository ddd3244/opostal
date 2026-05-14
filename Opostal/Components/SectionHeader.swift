import SwiftUI

struct SectionHeader: View {
    let eyebrow: String
    let title: String
    var trailing: AnyView? = nil

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            VStack(alignment: .leading, spacing: 6) {
                Text(eyebrow).eyebrow()
                Text(title)
                    .font(Type.display(34))
                    .foregroundStyle(Palette.ink)
                    .tracking(-0.5)
            }
            Spacer()
            trailing
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 12)
    }
}
