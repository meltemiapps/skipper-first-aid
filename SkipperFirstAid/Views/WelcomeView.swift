import SwiftUI

/// First launch: the user must acknowledge both disclaimers before using the app.
struct WelcomeView: View {
    @AppStorage("hasAcknowledgedDisclaimer") private var acknowledged = false
    @State private var notSubstitute = false
    @State private var notAffiliated = false
    @State private var showingPolicy = false

    private var ready: Bool { notSubstitute && notAffiliated }

    var body: some View {
        GeometryReader { outer in
        ScrollView {
            GlassGroup(spacing: 22) {
            VStack(alignment: .leading, spacing: 22) {
                AppMark(size: 70)
                    .frame(width: 88, height: 88)
                    .glassCard(cornerRadius: 28, prominent: true)

                VStack(alignment: .leading, spacing: 10) {
                    Text("badge.unofficial")
                        .font(.caption.weight(.heavy))
                        .tracking(0.8)
                        .foregroundStyle(Theme.orangeLight)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .glassCard(cornerRadius: 14)
                        .accessibilityIdentifier("welcome.unofficial")
                    Text(verbatim: "Skipper First Aid")
                        .font(.system(size: 42, weight: .heavy))
                    Text("welcome.tagline")
                        .foregroundStyle(Theme.secondaryText)
                }

                VStack(alignment: .leading, spacing: 14) {
                    Text("welcome.beforeYouStart").font(.headline)
                    CheckRow(isOn: $notSubstitute, text: "welcome.ack1")
                        .accessibilityIdentifier("welcome.ack1")
                    CheckRow(isOn: $notAffiliated, text: "welcome.ack2")
                        .accessibilityIdentifier("welcome.ack2")
                }
                .padding(18)
                .glassCard(cornerRadius: 28)

                Label("welcome.languageHint", systemImage: "globe")
                    .font(.footnote.weight(.semibold))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 9)
                    .glassCard(cornerRadius: 18)
                    .frame(maxWidth: .infinity)

                Button {
                    acknowledged = true
                } label: {
                    if ready {
                        PrimaryButtonLabel(text: "welcome.continue")
                    } else {
                        SecondaryButtonLabel(text: "welcome.tickBoth")
                    }
                }
                .disabled(!ready)
                .accessibilityIdentifier("welcome.continue")

                Button("welcome.readPolicy") { showingPolicy = true }
                    .font(.footnote)
                    .foregroundStyle(Theme.orangeLight)
                    .frame(maxWidth: .infinity)
            }
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 22)
            .padding(.vertical, 40)
            .frame(maxWidth: 560)
            // Centred vertically when it fits (iPad); scrolls from the top when it does not.
            .frame(maxWidth: .infinity, minHeight: outer.size.height)
        }
        }
        .glowBackground()
        .sheet(isPresented: $showingPolicy) {
            NavigationStack {
                ScrollView { DisclaimerSections().padding(20) }
                    .glowBackground()
                    .navigationTitle("about.title")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .confirmationAction) {
                            Button("common.done") { showingPolicy = false }
                        }
                    }
            }
        }
    }
}

private struct CheckRow: View {
    @Binding var isOn: Bool
    let text: LocalizedStringKey

    var body: some View {
        Button {
            isOn.toggle()
        } label: {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: isOn ? "checkmark.square.fill" : "square")
                    .font(.title2)
                    .foregroundStyle(isOn ? Theme.orange : Theme.secondaryText)
                Text(text)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.92))
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }
}
