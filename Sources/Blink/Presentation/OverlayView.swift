import SwiftUI

struct OverlayView: View {
    let state: BreakState
    let onSkip: () -> Void

    var body: some View {
        ZStack {
            BlurBackground().ignoresSafeArea()
            EllipticalGradient(
                colors: [.black.opacity(0.15), .black.opacity(0.75)],
                center: .center, startRadiusFraction: 0.05, endRadiusFraction: 0.8
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                ZStack {
                    CountdownRing(progress: state.progress, lineWidth: 2).padding(10)
                    Text("\(state.remaining)")
                        .font(.system(size: 64, weight: .light, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(.white)
                        .contentTransition(.numericText(countsDown: true))
                        .animation(.smooth(duration: 0.4), value: state.remaining)
                }
                .frame(width: 230, height: 230)
                .glass(in: .circle)

                Text("Look at something far away")
                    .font(.system(size: 22, weight: .light))
                    .foregroundStyle(.white.opacity(0.9))

                VStack(spacing: 14) {
                    Button(action: onSkip) {
                        Text("Skip")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(.white.opacity(0.9))
                            .padding(.horizontal, 26)
                            .padding(.vertical, 10)
                            .contentShape(.capsule)
                    }
                    .buttonStyle(.plain)
                    .glass(in: .capsule, interactive: true)

                    Text("or press esc")
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.35))
                }
            }
        }
        .opacity(state.visible ? 1 : 0)
        .environment(\.colorScheme, .dark)
    }
}

private extension View {
    /// Clear Liquid Glass on macOS 26, a thin material before that.
    @ViewBuilder
    func glass(in shape: some Shape, interactive: Bool = false) -> some View {
        if #available(macOS 26, *) {
            glassEffect(interactive ? .clear.interactive() : .clear, in: shape)
        } else {
            background(.ultraThinMaterial, in: shape)
        }
    }
}
