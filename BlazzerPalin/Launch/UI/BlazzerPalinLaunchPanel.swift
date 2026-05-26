import SwiftUI

#if canImport(UIKit)
public struct BlazzerPalinLaunchPanel: View {
    public let configuration: BlazzerPalinConfiguration
    @AppStorage("settings.language") private var preferredLanguage = "en"
    @State private var isLoading = false
    @State private var statusMessage: String?
    @State private var presentedDestination: BlazzerPalinPresentedDestination?

    public init(configuration: BlazzerPalinConfiguration) {
        self.configuration = configuration
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Blazzer Palin Check", systemImage: "chart.line.uptrend.xyaxis")
                .font(.headline)
                .foregroundStyle(BlazzerPalinTheme.accent)

            Text("Sends the launch check and continues with the server-provided destination when available.")
                .font(.subheadline)
                .foregroundStyle(BlazzerPalinTheme.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            Button {
                Task { await loadDestination() }
            } label: {
                HStack {
                    if isLoading {
                        ProgressView()
                            .tint(BlazzerPalinTheme.navy)
                    }
                    Text(isLoading ? "Checking..." : "Check and open")
                        .font(.headline)
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(BlazzerPalinTheme.accent)
            .foregroundStyle(BlazzerPalinTheme.navy)
            .disabled(isLoading)

            if let statusMessage {
                Text(statusMessage)
                    .font(.footnote)
                    .foregroundStyle(BlazzerPalinTheme.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(BlazzerPalinTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .fullScreenCover(item: $presentedDestination) { destination in
            NavigationStack {
                BlazzerPalinBrowserScreen(configuration: destination.configuration)
            }
        }
        .blazzerPalinKeepsAudioAlive()
    }

    @MainActor
    private func loadDestination() async {
        isLoading = true
        statusMessage = nil
        defer { isLoading = false }

        do {
            let client = BlazzerPalinRequestClient(configuration: configuration)
            let decision = try await client.loadDecision(preferredLanguage: preferredLanguage)

            guard decision.enabled else {
                statusMessage = "Server returned false. Continuing with the local app."
                return
            }

            guard let url = decision.url else {
                statusMessage = "Server returned true but did not include a URL."
                return
            }

            presentedDestination = BlazzerPalinPresentedDestination(
                configuration: configuration.resolvedDestination(url)
            )
        } catch {
            statusMessage = error.localizedDescription
        }
    }
}

public struct BlazzerPalinPresentedDestination: Identifiable {
    public let id = UUID()
    public let configuration: BlazzerPalinConfiguration

    public init(configuration: BlazzerPalinConfiguration) {
        self.configuration = configuration
    }
}
#endif
